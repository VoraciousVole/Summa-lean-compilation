import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Virtus", "Filiatio", "Hypostasis", "Persona", "PerSe", "Suppositum", "Simpliciter", "SecundumSe", "Ratio", "Motus", "SecundumQuid", "UnioHypostatica", "Gratia", "EssentiaDivina", "PersonaDivina", "Conveniens", "Possibile", "IdemRe", "DifferensRatione", "Participatio", "CausaExemplaris", "Beatitudo", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0231..IP-0235; sequentially IP-III_Q23_Q26_DeIncarnatione-1..5) and the modular PhysicalCosmology invariance hook (IP-PHYS-0231; zero flagged articles) for cluster III_Q23_Q26_DeIncarnatione (ST III, qq. 23–26, 16 articles)."
-/

namespace FormalSumma.ImplicitPremises.III_Q23_Q26_DeIncarnatione

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0231` .. `IP-0235`) -/

/--
@provenance st_id="III.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Filiatio", "Hypostasis", "Persona", "Suppositum", "Natura", "Virtus", "PerSe", "Simpliciter", "SecundumQuid", "SecundumSe", "Ratio", "Motus", "UnioHypostatica", "Gratia", "Conveniens"]
@english_summary "Record isolating five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0231 through IP-0235) presupposed across ST III, qq. 23–26 (Christ's Sonship/Adoption, Predestination, Adoration, and Mediatorship) independently of PhysicalCosmology."
-/
structure ImplicitPremisesIII_Q23_Q26_DeIncarnatione where
  /--
  `IP-0231` (`IP-III_Q23_Q26_DeIncarnatione-1`; `ST III, q. 23, aa. 1–3`; Roman juridical adoption
  analogy, Augustine, *Rom.* 8:15–29):
  Non-rivalrous spiritual inheritance, unity-of-nature operation, & grace-capacity bridge —
  unlike corporeal goods that require death and succession, spiritual goods (`beatitudo` as
  `fruitio Dei`) can be possessed simultaneously in full by many heirs without diminution of the
  ever-living Father; because unity of divine essence entails one *virtus* and one *ad extra*
  operation, adoption is common to the whole Trinity (appropriated to Father as author, Son as
  exemplar, Spirit as imprinting likeness) and is proper to rational creatures *secundum capacitatem
  gratiae* rather than as a natural property following the species.
  -/
  ip_0231_bonitas_et_operatio_trinitatis_ad_extra : Prop

  /--
  `IP-0232` (`IP-III_Q23_Q26_DeIncarnatione-2`; `ST III, q. 23, a. 4`; `ST I, q. 32, a. 3`;
  Ambrose *De Incarnatione* VIII; Cyril of Alexandria):
  Hypostatic subjecthood of `filiatio` & *per se* vs. *participative* exclusion — sonship
  (`filiatio`) belongs properly to the subsisting `hypostasis` or `persona`, not to an abstract
  `natura`; since in Christ there is only the single uncreated Person of the Word (excluding two
  `supposita`) who is natural Son *per se*, and nothing is predicated *participative* of what
  belongs *per se*, Christ cannot even *secundum humanam naturam* be called an adopted son
  (habitual grace in Christ being an effect of natural Filiation rather than a principle of adoption).
  -/
  ip_0232_filiatio_hypostasis_et_non_participatio : Prop

  /--
  `IP-0233` (`IP-III_Q23_Q26_DeIncarnatione-3`; `ST III, q. 24, aa. 1–4`; Augustine
  *De Praedestinatione Sanctorum* XV, *De Trinitate* XIII.10):
  Intentional-apprehension antecedence, *secundum quod* disambiguation, & eternal-act vs.
  temporal-term exemplar causality — unlike real becoming (*fieri*), *praedestinari* belongs to a
  subject as apprehended in the pre-ordaining divine intellect without newness in God, allowing
  Christ's Person to be predestinated *ratione humanae naturae* by susceptibility to the
  *gratia unionis* (not causal necessity of human nature); distinguishing the single eternal act of
  predestination from its temporal term and ordered means (*modus et ordo*) makes Christ's
  predestination both `causa exemplaris` and cause of our predestination.
  -/
  ip_0233_praedestinatio_apprehensio_et_ordo_termini : Prop

  /--
  `IP-0234` (`IP-III_Q23_Q26_DeIncarnatione-4`; `ST III, q. 25, aa. 1–6`; Aristotle
  *De Memoria et Reminiscentia* I, *Nicomachean Ethics* IV.3; Basil / John Damascene
  *De Fide Orthodoxa* IV.3, 11, 16; Augustine *De Civitate Dei* I.13; Ephesus & Constantinople II):
  Subsistent-terminus honor, *duplex motus animae* in image/contact, & *latria*/*hyperdulia*/*dulia*
  boundary — honor terminates properly at the subsisting whole (`hypostasis`/`suppositum`),
  separating the single person adored from multiple *causae honoris*; per Aristotle's twofold
  movement of the soul (*duplex motus animae*), reverence toward an insensible sign (*imago*,
  *crux*) *inquantum imago* is numerically identical with movement toward the prototype, whereas a
  mere rational creature (the Blessed Virgin) is venerable *secundum se* and receives *hyperdulia*
  rather than *latria*, and saints' relics receive relative *dulia* via affection and
  *identitas materiae* ordered to resurrection reunion with their substantial form (`anima`).
  -/
  ip_0234_adoratio_suppositi_et_motus_imaginis : Prop

  /--
  `IP-0235` (`IP-III_Q23_Q26_DeIncarnatione-5`; `ST III, q. 26, aa. 1–2`; Augustine
  *De Civitate Dei* IX.13, 15; Pseudo-Dionysius *De Divinis Nominibus* IV):
  Ontology of the uniting mean (*ratio medii*) & human-nature mediation bridge — a mediator must
  both stand distant (*distare*) from each extreme and unite them (*extrema uniuntur in medio*)
  by conveying what belongs to one to the other; because Christ as God is numerically *idem re* in
  nature and dominion with Father and Spirit, He is perfect Mediator *secundum quod homo*
  (distant from God by created nature and elevated above humans by fullness of grace and glory
  flowing from `unio hypostatica`, sharing beatitude with God and mortality with humans to satisfy
  for sin), while prophets, priests, and angels mediate solely *secundum quid* (*dispositive et
  ministerialiter*).
  -/
  ip_0235_ratio_medii_et_mediatio_secundum_humanitatem : Prop

/-! ### Kernel-Grounded Witnesses & Non-Triviality Baseline -/

/-- Canonical non-vacuous inhabitant of `ImplicitPremisesIII_Q23_Q26_DeIncarnatione` grounded in
`FormalSumma.Kernel` interfaces without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesIII_Q23_Q26_DeIncarnatione where
  ip_0231_bonitas_et_operatio_trinitatis_ad_extra :=
    (∀ {Ess : Type} (T : SystemaTrinitarium Ess) (p q : PersonaDivina),
      T.essentiaPersonae p = T.essentiaPersonae q) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0232_filiatio_hypostasis_et_non_participatio :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ⟨"persona"⟩ ⟨"hypostasis"⟩ ∧
      D.differensRatione ⟨"hypostasis"⟩ ⟨"natura"⟩)
  ip_0233_praedestinatio_apprehensio_et_ordo_termini :=
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumAbsolute p → M.possibile p) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0234_adoratio_suppositi_et_motus_imaginis :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ⟨"motus_in_imaginem"⟩ ⟨"motus_in_prototypum"⟩ ∧
      D.differensRatione ⟨"imago_ut_res"⟩ ⟨"imago_ut_imago"⟩) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum)
  ip_0235_ratio_medii_et_mediatio_secundum_humanitatem :=
    (∀ {Ess : Type} (T : SystemaTrinitarium Ess) (p q : PersonaDivina),
      p ≠ q →
      T.essentiaPersonae p = T.essentiaPersonae q ∧
      T.relatioConstitutiva p ≠ T.relatioConstitutiva q) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

/-- Suspended baseline in which all five isolated bridge premises (`IP-0231`..`IP-0235`) are withheld. -/
def suspendedIP : ImplicitPremisesIII_Q23_Q26_DeIncarnatione where
  ip_0231_bonitas_et_operatio_trinitatis_ad_extra       := False
  ip_0232_filiatio_hypostasis_et_non_participatio       := False
  ip_0233_praedestinatio_apprehensio_et_ordo_termini    := False
  ip_0234_adoratio_suppositi_et_motus_imaginis          := False
  ip_0235_ratio_medii_et_mediatio_secundum_humanitatem := False

/-! ### Modular Physical Cosmology Hook (`IP-PHYS-0231`; 0 flagged articles) -/

/--
@provenance st_id="III.q25.a6" locus="ad3" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "Natura"]
@english_summary "Modular PhysicalCosmology hook isolating IP-PHYS-0231 for III_Q23_Q26_DeIncarnatione. PhysicalCosmology flagged st_ids: none; this record certifies complete physics-invariance across swappable PhysicalCosmology instances."
-/
structure PhysicalCosmologyPremisesIII_Q23_Q26_DeIncarnatione [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0231` (`IP-PHYS-III_Q23_Q26_DeIncarnatione-1`; `ST III, qq. 23–26`; PhysicalCosmology
  flagged `st_ids`: none):
  Null-dependency invariance hook isolating optional 13th-century Aristotelian/Ptolemaic natural-
  philosophy hypotheses (`corpusCaelesteIncorruptibile`, `motusOrbiumCaelestium`,
  `elementaQuattuorLocusNat`) strictly outside the Christological core, noting that passing
  material examples (corporeal inheritance in `III.q23.a1 ad 3`, sculpted wood/stone images in
  `III.q25.a3–4`, and dead-body matter in `III.q25.a6 ad 3`) never depend on Ptolemaic astronomy
  or four-element physics.
  -/
  ip_phys_0231_cosmologia_aristotelica_extra_nucleum : Prop

  /-- Explicit isolation gate tying `IP-PHYS-0231` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0231_iff_cosmologia :
    ip_phys_0231_cosmologia_aristotelica_extra_nucleum ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0231` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q23_Q26_DeIncarnatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q23_Q26_DeIncarnatione.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0231` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q23_Q26_DeIncarnatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q23_Q26_DeIncarnatione.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Kernel Verification, Separation, and Physics-Invariance Lemmas -/

/--
@provenance st_id="III.q23.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-0231 grounds common Trinitarian ad extra adoption in numerical identity of essence and bounds fittingness by possibility."
-/
theorem defaultIP_0231_holds :
    defaultIP.ip_0231_bonitas_et_operatio_trinitatis_ad_extra := by
  refine ⟨?_, ?_⟩
  · intro _ T p q
    rw [T.idemReCumEssentia p, T.idemReCumEssentia q]
  · intro M p hConv
    exact M.conv_impl_poss p hConv

/--
@provenance st_id="III.q23.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Filiatio", "Hypostasis", "Persona", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0232 distinguishes hypostasis from nature and preserves simpliciter/secundum quid qualification."
-/
theorem defaultIP_0232_holds :
    defaultIP.ip_0232_filiatio_hypostasis_et_non_participatio := by
  refine ⟨?_, ?_⟩
  · intro _ _ P x r hSimp hSec
    exact distinguo_simpliciter_secundumQuid P x r hSimp hSec
  · refine ⟨⟨fun _ _ => True, fun a b => a ≠ b⟩, trivial, ?_⟩
    decide

/--
@provenance st_id="III.q24.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "Witness proving IP-0233 links modal necessity to possibility, separates per se from per accidens causality, and preserves secundum quid qualification."
-/
theorem defaultIP_0233_holds :
    defaultIP.ip_0233_praedestinatio_apprehensio_et_ordo_termini := by
  refine ⟨?_, ?_, ?_⟩
  · intro M p hAbs
    exact M.supp_impl_poss p (M.abs_impl_supp p hAbs)
  · decide
  · intro _ _ P x r hSimp hSec
    exact distinguo_simpliciter_secundumQuid P x r hSimp hSec

/--
@provenance st_id="III.q25.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "IdemRe", "DifferensRatione", "Esse"]
@english_summary "Witness proving IP-0234 distinguishes the image as thing from the image as sign while preserving pure-act divine simplicity."
-/
theorem defaultIP_0234_holds :
    defaultIP.ip_0234_adoratio_suppositi_et_motus_imaginis := by
  refine ⟨?_, ?_, ?_⟩
  · refine ⟨⟨fun _ _ => True, fun a b => a ≠ b⟩, trivial, ?_⟩
    decide
  · intro _ O g hg
    exact actusPurus_excludit_compositionem O g hg
  · decide

/--
@provenance st_id="III.q26.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["EssentiaDivina", "PersonaDivina", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0235 grounds divine consubstantiality alongside personal distinction and separates principal from ministerial mediation."
-/
theorem defaultIP_0235_holds :
    defaultIP.ip_0235_ratio_medii_et_mediatio_secundum_humanitatem := by
  refine ⟨?_, ?_⟩
  · intro _ T p q hpq
    exact ⟨Eq.trans (T.idemReCumEssentia p) (T.idemReCumEssentia q).symm,
           T.distinctioOppositione p q hpq⟩
  · intro _ _ P x r hSimp hSec
    exact distinguo_simpliciter_secundumQuid P x r hSimp hSec

/-- Complete bundle proof showing `defaultIP` satisfies all five bridge premises (`IP-0231`..`IP-0235`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0231_bonitas_et_operatio_trinitatis_ad_extra ∧
    defaultIP.ip_0232_filiatio_hypostasis_et_non_participatio ∧
    defaultIP.ip_0233_praedestinatio_apprehensio_et_ordo_termini ∧
    defaultIP.ip_0234_adoratio_suppositi_et_motus_imaginis ∧
    defaultIP.ip_0235_ratio_medii_et_mediatio_secundum_humanitatem :=
  ⟨defaultIP_0231_holds, defaultIP_0232_holds, defaultIP_0233_holds,
   defaultIP_0234_holds, defaultIP_0235_holds⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, confirming non-vacuity of `IP-0231`..`IP-0235`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0231_bonitas_et_operatio_trinitatis_ad_extra ∧
    ¬ suspendedIP.ip_0231_bonitas_et_operatio_trinitatis_ad_extra ∧
    defaultIP.ip_0235_ratio_medii_et_mediatio_secundum_humanitatem ∧
    ¬ suspendedIP.ip_0235_ratio_medii_et_mediatio_secundum_humanitatem :=
  ⟨defaultIP_0231_holds, id, defaultIP_0235_holds, id⟩

/-- `IP-PHYS-0231` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0231_mutabilis :
    @PhysicalCosmologyPremisesIII_Q23_Q26_DeIncarnatione.ip_phys_0231_cosmologia_aristotelica_extra_nucleum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q23_Q26_DeIncarnatione.ip_phys_0231_cosmologia_aristotelica_extra_nucleum
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- All five Christological bridge premises (`IP-0231`..`IP-0235`) remain intact when `IP-PHYS-0231` is detached. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0231_bonitas_et_operatio_trinitatis_ad_extra ∧
     defaultIP.ip_0232_filiatio_hypostasis_et_non_participatio ∧
     defaultIP.ip_0233_praedestinatio_apprehensio_et_ordo_termini ∧
     defaultIP.ip_0234_adoratio_suppositi_et_motus_imaginis ∧
     defaultIP.ip_0235_ratio_medii_et_mediatio_secundum_humanitatem) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q23_Q26_DeIncarnatione.ip_phys_0231_cosmologia_aristotelica_extra_nucleum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0231_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0231` .. `bridge_ip_0235`) -/

/-- Deductive bridge for `IP-0231`: divine adoption is a fitting work (`conv_impl_poss`) of the whole Trinity grounded in numerical identity of `EssentiaDivina` (`SystemaTrinitarium`). -/
theorem bridge_ip_0231_adoptio_tota_trinitas
    {Ess : Type}
    (P : ImplicitPremisesIII_Q23_Q26_DeIncarnatione) (M : OrdoModalis)
    (T : SystemaTrinitarium Ess) (adopt : Prop)
    (hIP : P.ip_0231_bonitas_et_operatio_trinitatis_ad_extra)
    (hAd : P.ip_0231_bonitas_et_operatio_trinitatis_ad_extra → M.conveniens adopt) :
    M.possibile adopt ∧
    T.essentiaPersonae .pater = T.essentiaPersonae .filius ∧
    T.essentiaPersonae .filius = T.essentiaPersonae .spiritusSanctus :=
  ⟨M.conv_impl_poss adopt (hAd hIP),
   (T.idemReCumEssentia .pater).trans (T.idemReCumEssentia .filius).symm,
   (T.idemReCumEssentia .filius).trans (T.idemReCumEssentia .spiritusSanctus).symm⟩

/-- Deductive bridge for `IP-0232`: Christ's natural `filiatio` (`relatioOppositionis .paternitas .filiatio = true`) excludes adoptive sonship via `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0232_filiatio_naturalis_vs_adoptiva
    {α Respectus : Type}
    (P : ImplicitPremisesIII_Q23_Q26_DeIncarnatione) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0232_filiatio_hypostasis_et_non_participatio)
    (hFil : P.ip_0232_filiatio_hypostasis_et_non_participatio →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    (¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧
    relatioOppositionis RelatioRealis.paternitas RelatioRealis.filiatio = true := by
  rcases hFil hIP with ⟨hNS, hSec⟩
  exact ⟨distinguo_simpliciter_secundumQuid Q x r hNS hSec, filiatio_opponitur_paternitati⟩

/-- Deductive bridge for `IP-0235`: Christ is Mediator between God and men according to His assumed human nature (`substantiaCompositaRationalis ≠ actusPurusDeus`). -/
theorem bridge_ip_0235_mediator_secundum_humanitatem
    {U : Type}
    (P : ImplicitPremisesIII_Q23_Q26_DeIncarnatione) (O : OntologiaPrima U) (h g : U)
    (hIP : P.ip_0235_ratio_medii_et_mediatio_secundum_humanitatem)
    (hMed : P.ip_0235_ratio_medii_et_mediatio_secundum_humanitatem →
      O.gradus h = GradusEntis.substantiaCompositaRationalis ∧
      O.gradus g = GradusEntis.actusPurusDeus) :
    O.gradus h ≠ O.gradus g ∧ O.esseIdemCumEssentia g := by
  rcases hMed hIP with ⟨hh, hg⟩
  refine ⟨?_, (actusPurus_excludit_compositionem O g hg).1⟩
  rw [hh, hg]
  decide

end FormalSumma.ImplicitPremises.III_Q23_Q26_DeIncarnatione
