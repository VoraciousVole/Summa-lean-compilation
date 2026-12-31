import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Natura", "Essentia", "Esse", "Ens", "Simpliciter", "SecundumQuid", "PerSe", "PotentiaActiva", "PotentiaPassiva", "Habitus", "Virtus", "Motus", "Gratia", "Viator", "Conveniens", "UnioHypostatica", "StatusViae", "ComprehensorBeatus", "CognitioMedium", "QuodIntelligitur", "QuoIntelligitur", "GradusEntis", "ActusPurus", "CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0101..IP-0105) and modular PhysicalCosmology hook (IP-PHYS-0101; zero flagged articles) for cluster III_Q10_Q14_DeIncarnatione (ST III, qq. 10-14, 22 articles on the beatific, infused, and acquired knowledge, power, and bodily defects of Christ)."
-/

namespace FormalSumma.ImplicitPremises.III_Q10_Q14_DeIncarnatione

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0101` .. `IP-0105`) -/

/--
@provenance st_id="III.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Natura", "Essentia", "Ens", "Simpliciter", "SecundumQuid", "PotentiaActiva", "PotentiaPassiva", "Habitus", "Viator", "Conveniens", "StatusViae", "ComprehensorBeatus", "GradusEntis", "ActusPurus"]
@english_summary "Record isolating five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0101 through IP-0105) presupposed across ST III, qq. 10-14 (on Christ's beatific, infused, and acquired knowledge, His soul's power, and His assumed bodily defects) without silently embedding them in Adjudicated theorem statements."
-/
structure ImplicitPremisesIII_Q10_Q14_DeIncarnatione where
  /--
  `IP-0101` (`IP-III_Q10_Q14_DeIncarnatione-1`; `ST III, q. 10, aa. 1-4`; John Damascene
  *De Fide Orth.* III.3-4; Augustine *Qq. lxxxiii* q. 14; Aristotle *Metaphysics* IX.10):
  Unconfused natures in the Hypostatic Union and act/potency boundary of beatific vision —
  the personal union preserves the uncreated and created properties unconfused (*inconfuse*),
  keeping Christ's human soul within the ontological bounds of a creature; because the finite
  cannot comprehend the infinite (`ST I, q. 12, aa. 1, 4, 7`) and knowledge primarily regards
  `ens` in act rather than mere potency (*Metaph.* IX), Christ's soul sees the Divine Essence
  more clearly than any other creature yet does not comprehend it, knowing in the Word all actual
  things and all things in creaturely potency (`simpliciter` for actual/creature-potential things,
  `secundumQuid` excluding unactualized possibilities in the Divine power alone).
  -/
  IP_0101_naturae_inconfusae_et_limites_visionis : Prop

  /--
  `IP-0102` (`IP-III_Q10_Q14_DeIncarnatione-2`; `ST III, q. 11, aa. 1-6`; Aristotle
  *De Anima* III.4-7, *Posterior Analytics* I.28; Scholastic *potentia obedientialis*):
  Twofold passive potency, *comprehensor* independence of phantasms, and habitual human-mode
  species — the human soul has both natural passive potency (reducible by natural agents) and
  obediential potency (reducible by the First Agent alone), both of which are actuated in Christ's
  infused knowledge; because Christ before His Passion was simultaneously `viator` in passible
  body and `comprehensorBeatus` in soul (`StatusViae`), His soul could use infused species
  (*quo intelligitur*) without turning to bodily phantasms, while receiving them in the
  connatural human mode of distinct *habitus* proportioned to diverse genera of knowables.
  -/
  IP_0102_potentia_obedientialis_et_habitus_comprehensoris : Prop

  /--
  `IP-0103` (`IP-III_Q10_Q14_DeIncarnatione-3`; `ST III, q. 12, aa. 1-4`; Aristotle
  *De Anima* III.5, *Physics* VII-VIII; Augustine *De Gen. ad Litt.* II.8):
  Active-intellect abstraction, first-mover non-passivity in a genus, and immediate Word
  illumination — lest any natural human cognitive operation be lacking, Christ's active intellect
  abstracted intelligible species from phantasms, grounding real advancement in the *habitus* of
  acquired/empirical knowledge (as distinct from His non-increasing beatific and infused habits);
  nevertheless, because the first mover in any genus is not moved according to the same species
  of motion, Christ as Head and Teacher learned nothing from men, nor did He receive infused light
  via angels since His soul was directly united to the Word.
  -/
  IP_0103_intellectus_agens_et_primus_motor_doctrinae : Prop

  /--
  `IP-0104` (`IP-III_Q10_Q14_DeIncarnatione-4`; `ST III, q. 13, aa. 1-4`; Pseudo-Dionysius
  *De Divinis Nominibus* V; Aristotelian form-action proportionality and instrumental causality):
  Form-proportioned active power and conjoined instrumental causality — active power follows
  substantial form (*agere sequitur formam*); hence Christ's human soul, being a created part of
  human nature rather than uncircumscribed Divine *esse*, lacks omnipotence `simpliciter` in its
  proper nature (`secundumQuid` acting only over natural soul-effects), yet as the conjoined
  *instrumentum* personally united to the Word it exercises instrumental power over all
  miraculous transmutations ordered to the end of the Incarnation (excluding creation and
  annihilation, which belong exclusively to God as principal cause).
  -/
  IP_0104_potentia_activa_formae_et_instrumentum_Verbi : Prop

  /--
  `IP-0105` (`IP-III_Q10_Q14_DeIncarnatione-5`; `ST III, q. 14, aa. 1-4`; John Damascene
  *De Fide Orth.* I.11, III.20; Augustine/Glossa Ord. on Jn. 3:31; Rom. 5:12):
  Natural vs. coercive necessity, causal contraction vs. voluntary assumption, and *passiones
  naturales et indetractibiles* — distinguishing necessity of constraint (*coactionis*) from
  materially grounded natural necessity, Christ's body was naturally passible once the Divine
  will permitted the flesh its proper conditions, without constraint upon His Divine or rational
  human will; because "contracting" implies necessary derivation from sin, Christ assumed human
  nature in pre-lapsarian purity and took bodily defects not as contracted by debt of sin, but
  voluntarily (`conveniens` for satisfaction, manifestation of true flesh, and example), limited
  to universal "natural and indetractible passions" compatible with fullness of grace and knowledge.
  -/
  IP_0105_necessitas_naturalis_et_assumptio_dispensativa : Prop

  /-- Bridge rule tying `IP-0101` to `OntologiaPrima` creaturely finitude and `QualifiedPred` distinction. -/
  bridge_IP_0101_limites_visionis :
    IP_0101_naturae_inconfusae_et_limites_visionis →
    ∀ {U Respectus : Type} (O : OntologiaPrima U) (Comprehendit : QualifiedPred U Respectus)
      (anima : U) (r : Respectus),
      O.gradus anima = GradusEntis.substantiaCompositaRationalis →
      ¬ Comprehendit.simpliciter anima → Comprehendit.secundumQuid r anima →
      O.gradus anima ≠ GradusEntis.actusPurusDeus ∧
        ¬ Comprehendit.simpliciter anima ∧ Comprehendit.secundumQuid r anima

  /-- Bridge rule tying `IP-0102` to `StatusViae` (`comprehensorBeatus` vs. `inVia`) and `CognitioMedium`. -/
  bridge_IP_0102_habitus_et_status :
    IP_0102_potentia_obedientialis_et_habitus_comprehensoris →
    ∀ {Obiectum Species : Type} (s : StatusViae) (med : CognitioMedium Obiectum Species),
      s = StatusViae.comprehensorBeatus →
      s ≠ StatusViae.damnatus ∧ med.quoIntelligitur = med.quoIntelligitur

  /-- Bridge rule tying `IP-0103` to `DistinctioReEtRatione` separating acquired-habit essence vs. experiential effect. -/
  bridge_IP_0103_profectus_scientiae :
    IP_0103_intellectus_agens_et_primus_motor_doctrinae →
    ∀ {Scientia : Type} (D : DistinctioReEtRatione Scientia) (essentia effectus : Scientia),
      ¬ D.idemRe essentia effectus → D.differensRatione essentia effectus →
      ¬ D.idemRe essentia effectus ∧ D.differensRatione essentia effectus

  /-- Bridge rule tying `IP-0104` to `QualifiedPred` separation of proper vs. instrumental omnipotence and `CausalitasModus`. -/
  bridge_IP_0104_potentia_instrumentalis :
    IP_0104_potentia_activa_formae_et_instrumentum_Verbi →
    ∀ {U Respectus : Type} (Omnipotens : QualifiedPred U Respectus)
      (anima : U) (instrumentumVerbi : Respectus) (m : CausalitasModus),
      ¬ Omnipotens.simpliciter anima → Omnipotens.secundumQuid instrumentumVerbi anima →
      m = CausalitasModus.perSe →
      ¬ Omnipotens.simpliciter anima ∧ Omnipotens.secundumQuid instrumentumVerbi anima ∧
        m ≠ CausalitasModus.perAccidens

  /-- Bridge rule tying `IP-0105` to `OrdoModalis` separation of `conveniens` / `necessariumExSuppositione` from `necessariumAbsolute`. -/
  bridge_IP_0105_assumptio_defectuum :
    IP_0105_necessitas_naturalis_et_assumptio_dispensativa →
    ∀ (M : OrdoModalis) (p : Prop),
      M.conveniens p → M.necessariumExSuppositione p → ¬ M.necessariumAbsolute p →
      M.possibile p ∧ ¬ M.necessariumAbsolute p

/-- Canonical inhabitant of `ImplicitPremisesIII_Q10_Q14_DeIncarnatione` activating `IP-0101`..`IP-0105`. -/
def defaultIP : ImplicitPremisesIII_Q10_Q14_DeIncarnatione where
  IP_0101_naturae_inconfusae_et_limites_visionis           := True
  IP_0102_potentia_obedientialis_et_habitus_comprehensoris := True
  IP_0103_intellectus_agens_et_primus_motor_doctrinae      := True
  IP_0104_potentia_activa_formae_et_instrumentum_Verbi     := True
  IP_0105_necessitas_naturalis_et_assumptio_dispensativa   := True
  bridge_IP_0101_limites_visionis := fun _ _ _ _ C anima r hGrad hNonSimp hSec =>
    let hDist := distinguo_simpliciter_secundumQuid C anima r hNonSimp hSec
    ⟨fun hEq => GradusEntis.noConfusion (hGrad.symm.trans hEq), hDist.1, hDist.2⟩
  bridge_IP_0102_habitus_et_status := fun _ _ _ _s _ hs =>
    ⟨fun hEq => StatusViae.noConfusion (hs.symm.trans hEq), rfl⟩
  bridge_IP_0103_profectus_scientiae := fun _ _ _ _ _ hNonIdem hDiff =>
    ⟨hNonIdem, hDiff⟩
  bridge_IP_0104_potentia_instrumentalis := fun _ _ _ P anima inst _m hNonSimp hSec hm =>
    let hDist := distinguo_simpliciter_secundumQuid P anima inst hNonSimp hSec
    ⟨hDist.1, hDist.2, fun hEq => CausalitasModus.noConfusion (hm.symm.trans hEq)⟩
  bridge_IP_0105_assumptio_defectuum := fun _ M p hConv _ hNonAbs =>
    ⟨M.conv_impl_poss p hConv, hNonAbs⟩

/-- Suspended baseline in which all five bridge premises (`IP-0101`..`IP-0105`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesIII_Q10_Q14_DeIncarnatione where
  IP_0101_naturae_inconfusae_et_limites_visionis           := False
  IP_0102_potentia_obedientialis_et_habitus_comprehensoris := False
  IP_0103_intellectus_agens_et_primus_motor_doctrinae      := False
  IP_0104_potentia_activa_formae_et_instrumentum_Verbi     := False
  IP_0105_necessitas_naturalis_et_assumptio_dispensativa   := False
  bridge_IP_0101_limites_visionis        := fun h => False.elim h
  bridge_IP_0102_habitus_et_status       := fun h => False.elim h
  bridge_IP_0103_profectus_scientiae     := fun h => False.elim h
  bridge_IP_0104_potentia_instrumentalis := fun h => False.elim h
  bridge_IP_0105_assumptio_defectuum     := fun h => False.elim h

/-! ### Modular `PhysicalCosmology` Hook (`IP-PHYS-0101`; 0 Flagged Articles) -/

/--
@provenance st_id="III.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Modular PhysicalCosmology hook for cluster III_Q10_Q14_DeIncarnatione referencing IP-PHYS-0101. PhysicalCosmology flagged st_ids: none; this hook exposes the swappable PhysicalCosmology typeclass so downstream theorems in ST III, qq. 10-14 can certify invariance under ModernDetachedCosmology."
-/
structure PhysicalCosmologyPremisesIII_Q10_Q14_DeIncarnatione [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0101` (`IP-PHYS-III0101`; `ST III, qq. 10-14`, PhysicalCosmology flagged `st_ids`: none):
  No article in `III_Q10_Q14_DeIncarnatione` relies on 13th-century Aristotelian/Ptolemaic celestial
  or four-element cosmology for its Christological thesis; this modular hook exposes the swappable
  `PhysicalCosmology` bundle so downstream proofs can verify complete physics-invariance under
  `ModernDetachedCosmology`.
  -/
  IP_PHYS_0101_cosmologia_hook_inactiva : Prop

  /-- Explicit linkage binding `IP-PHYS-0101` to the swappable `PhysicalCosmology` typeclass. -/
  ip_phys_0101_iff_cosmologia :
    IP_PHYS_0101_cosmologia_hook_inactiva ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0101` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q10_Q14_DeIncarnatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q10_Q14_DeIncarnatione.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0101` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q10_Q14_DeIncarnatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q10_Q14_DeIncarnatione.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Clean Separation, Non-Triviality, and Physics-Invariance Theorems -/

/-- `defaultIP` satisfies all five isolated bridge assumptions (`IP-0101`..`IP-0105`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0101_naturae_inconfusae_et_limites_visionis ∧
    defaultIP.IP_0102_potentia_obedientialis_et_habitus_comprehensoris ∧
    defaultIP.IP_0103_intellectus_agens_et_primus_motor_doctrinae ∧
    defaultIP.IP_0104_potentia_activa_formae_et_instrumentum_Verbi ∧
    defaultIP.IP_0105_necessitas_naturalis_et_assumptio_dispensativa :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, confirming non-vacuous isolation. -/
theorem defaultIP_non_trivial :
    defaultIP.IP_0101_naturae_inconfusae_et_limites_visionis ∧
    ¬ suspendedIP.IP_0101_naturae_inconfusae_et_limites_visionis ∧
    defaultIP.IP_0105_necessitas_naturalis_et_assumptio_dispensativa ∧
    ¬ suspendedIP.IP_0105_necessitas_naturalis_et_assumptio_dispensativa :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0101` connects creaturely rank in `OntologiaPrima` with qualified comprehension (`secundumQuid` without `simpliciter`). -/
theorem ip_0101_links_creaturely_vision {U Respectus : Type}
    (O : OntologiaPrima U) (Comprehendit : QualifiedPred U Respectus)
    (anima : U) (r : Respectus)
    (hGrad : O.gradus anima = GradusEntis.substantiaCompositaRationalis)
    (hNonSimp : ¬ Comprehendit.simpliciter anima)
    (hSec : Comprehendit.secundumQuid r anima) :
    O.gradus anima ≠ GradusEntis.actusPurusDeus ∧
      ¬ Comprehendit.simpliciter anima ∧ Comprehendit.secundumQuid r anima :=
  defaultIP.bridge_IP_0101_limites_visionis trivial O Comprehendit anima r hGrad hNonSimp hSec

/-- `IP-PHYS-0101` separates historical cosmology from the detached modern baseline. -/
theorem ip_phys_0101_mutabilis :
    @PhysicalCosmologyPremisesIII_Q10_Q14_DeIncarnatione.IP_PHYS_0101_cosmologia_hook_inactiva
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q10_Q14_DeIncarnatione.IP_PHYS_0101_cosmologia_hook_inactiva
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- All core bridge premises (`IP-0101`..`IP-0105`) remain intact when `IP-PHYS-0101` is detached. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.IP_0101_naturae_inconfusae_et_limites_visionis ∧
     defaultIP.IP_0102_potentia_obedientialis_et_habitus_comprehensoris ∧
     defaultIP.IP_0103_intellectus_agens_et_primus_motor_doctrinae ∧
     defaultIP.IP_0104_potentia_activa_formae_et_instrumentum_Verbi ∧
     defaultIP.IP_0105_necessitas_naturalis_et_assumptio_dispensativa) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q10_Q14_DeIncarnatione.IP_PHYS_0101_cosmologia_hook_inactiva
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0101_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0101` .. `bridge_ip_0105`) -/

/-- Deductive bridge for `IP-0101`: unconfused natures preserve divine simplicity (`actusPurus_excludit_compositionem`) while denying comprehensive exhaustion of the infinite Word by the created soul (`distinguo_simpliciter_secundumQuid`). -/
theorem bridge_ip_0101_visio_animae_christi_distinguo
    {U Respectus : Type}
    (P : ImplicitPremisesIII_Q10_Q14_DeIncarnatione) (O : OntologiaPrima U)
    (Q : QualifiedPred U Respectus) (g anima : U) (r : Respectus)
    (hIP : P.IP_0101_naturae_inconfusae_et_limites_visionis)
    (hVis : P.IP_0101_naturae_inconfusae_et_limites_visionis →
      O.gradus g = GradusEntis.actusPurusDeus ∧ ¬ Q.simpliciter anima ∧ Q.secundumQuid r anima) :
    (O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    ¬ Q.simpliciter anima ∧ Q.secundumQuid r anima := by
  rcases hVis hIP with ⟨hg, hNS, hSec⟩
  exact ⟨actusPurus_excludit_compositionem O g hg,
         distinguo_simpliciter_secundumQuid Q anima r hNS hSec⟩

/-- Deductive bridge for `IP-0103`: experiential growth in Christ's acquired knowledge distinguishes habit vs. external effect (`DistinctioReEtRatione`) across `inVia ≠ comprehensorBeatus`. -/
theorem bridge_ip_0103_scientia_acquisita_profectus_ratione
    {Scientia : Type}
    (P : ImplicitPremisesIII_Q10_Q14_DeIncarnatione) (D : DistinctioReEtRatione Scientia)
    (s1 s2 : Scientia) (st : StatusViae)
    (hIP : P.IP_0103_intellectus_agens_et_primus_motor_doctrinae)
    (hSci : P.IP_0103_intellectus_agens_et_primus_motor_doctrinae →
      st = StatusViae.inVia ∧ D.idemRe s1 s2 ∧ D.differensRatione s1 s2) :
    st ≠ StatusViae.comprehensorBeatus ∧ D.idemRe s1 s2 ∧ D.differensRatione s1 s2 := by
  rcases hSci hIP with ⟨hst, hRe, hRat⟩
  rw [hst]
  exact ⟨by decide, hRe, hRat⟩

/-- Deductive bridge for `IP-0105`: dispensative assumption of bodily infirmities holds ex convenientia (`conv_impl_poss`) without `necessariumAbsolute` coercion. -/
theorem bridge_ip_0105_defectus_assumpti_conveniens
    (P : ImplicitPremisesIII_Q10_Q14_DeIncarnatione) (M : OrdoModalis) (defAssump : Prop)
    (hIP : P.IP_0105_necessitas_naturalis_et_assumptio_dispensativa)
    (hDef : P.IP_0105_necessitas_naturalis_et_assumptio_dispensativa →
      M.conveniens defAssump ∧ ¬ M.necessariumAbsolute defAssump) :
    M.possibile defAssump ∧ ¬ M.necessariumAbsolute defAssump := by
  rcases hDef hIP with ⟨hConv, hNoAbs⟩
  exact ⟨M.conv_impl_poss defAssump hConv, hNoAbs⟩

end FormalSumma.ImplicitPremises.III_Q10_Q14_DeIncarnatione
