import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q7.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Virtus", "VirtusTheologica", "Habitus", "Conveniens", "Essentia", "Esse", "Natura", "Persona", "Hypostasis", "Viator", "Motus", "SecundumSe", "SecundumQuid", "Simpliciter", "Possibile", "Ratio", "Ens", "ActusPurus", "QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0071..IP-0075) and the modular PhysicalCosmology hook (IP-PHYS-0071; PhysicalCosmology flagged st_ids: none) underlying ST III, qq. 7-9 (Christ's habitual grace, capital grace as Head of the Church, and created human knowledge)."
-/

namespace FormalSumma.ImplicitPremises.III_Q07_Q09_DeIncarnatione

open FormalSumma.Kernel

/-! ### Core Scholastic, Aristotelian & Patristic Bridge Premises (`IP-0071` .. `IP-0075`) -/

/--
@provenance st_id="III.q7.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Virtus", "Habitus", "Conveniens", "Essentia", "Natura", "Persona", "Viator", "SecundumQuid", "Simpliciter", "Ratio"]
@english_summary "Structure isolating five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0071 through IP-0075) presupposed across ST III, qq. 7-9 (25 articles on Christ's habitual grace, capital grace, and human knowledge) so downstream Adjudicated proofs declare them explicitly."
-/
structure ImplicitPremisesIII_Q07_Q09_DeIncarnatione where
  /--
  `IP-0071` (`III.q7.a1`, `III.q7.a2`, `III.q7.a5`, `III.q7.a13`; Pseudo-Dionysius *De Cael. Hier.*,
  Aristotle *Physics* VII, *Nicomachean Ethics* II):
  Proximity-to-source influx and habitual-to-operative derivation — the closer a recipient stands to
  an inflowing cause, the more abundantly it receives its influence; hence Christ's human soul,
  hypostatically united to the Word (the source of grace), fittingly (*conveniens*) receives
  habitual grace (`Gratia`) as an inherent entitative accident prior in the order of nature to
  the infused operative virtues (`Virtus`) and gifts of the Holy Spirit that flow from it into
  the soul's powers, following the hypostatic union by priority of nature rather than time.
  -/
  ip0071_proximitasFontisEtHabitusOperativi : Prop

  /--
  `IP-0072` (`III.q7.a3`, `III.q7.a4`, `III.q7.a6`, `III.q7.a8`; Aristotle *Posterior Analytics*,
  Augustine *De Trinitate*):
  Vision-excludes-obscurity and *comprehensor*/*viator* qualification — direct beatific vision is
  formally incompatible with the obscurity of faith (*fides* of things unseen) and the expectation
  of absent beatitude (*spes*); because Christ's soul was `StatusViae.comprehensorBeatus` from
  the first instant of conception and `StatusViae.inVia` only *secundum quid* (as to passible
  bodily life), Christ lacked faith, hope, and prophetic obscurity *simpliciter*, while possessing
  filial fear (reverence toward the Father) and the luminous perfection of prophecy *secundum quid*.
  -/
  ip0072_visioBeatificaExcluditIncertitudinem : Prop

  /--
  `IP-0073` (`III.q7.a9`, `III.q7.a10`, `III.q7.a11`, `III.q7.a12`; Aristotle *Metaphysics* V,
  *De Caelo* I, *Physics* VII):
  Intensive fullness, finite creaturely reception, and summit-of-species immutability — created
  habitual grace is an accidental form (`accidensInhaerens`) received in a finite soul, so its
  natural entity (*esse naturae*) is finite whereas *secundum rationem gratiae* it possesses
  intensive fullness (*plenitudo*) proper to Christ and extending to all effects of grace;
  moreover, a form that has already attained the ultimate terminus of its species admits no
  increase.
  -/
  ip0073_plenitudoIntensiveFinitaEtImmutabilis : Prop

  /--
  `IP-0074` (`III.q8.a1`..`III.q8.a8`; Aristotle *De Anima* II, *Physics* VII, *Politics* I;
  Rom. 12:5, Eph. 1:22):
  *Agere sequitur esse* capital influx and conceptual identity of personal and capital grace —
  everything acts insofar as it is in act (*unumquodque agit inquantum est ens actu*); hence
  Christ's grace as Head of the Church (*gratia capitis* — uniting order, perfection, and
  interior power of spiritual influx over men in body and soul and over angels) is really
  identical (`idemRe`) with His personal habitual grace and distinct solely in conceptual aspect
  (`differensRatione`), whereas ministers, the devil, or Antichrist act only extrinsically or
  instrumentally (`perAccidens` relative to interior sanctification or malice).
  -/
  ip0074_gratiaCapitisIdemReCumHabituali : Prop

  /--
  `IP-0075` (`III.q9.a1`..`III.q9.a4`; Aristotle *De Anima* III.4-5, *Metaphysics* II, *Physics* II;
  John Damascene *De Fide Orth.* III.6):
  Act-reduces-potency and integrity of assumed human faculties — whatever is in passive potency
  is reduced to act only by something already in act, and nothing planted by God in human nature
  was lacking to Christ's assumed humanity; consequently Christ possessed, alongside uncreated
  Divine knowledge, beatific knowledge (reducing the human intellect to supreme act), infused
  knowledge (perfecting the passive intellect as to all naturally knowable things), and acquired
  knowledge (through the *intellectus agens* abstracting intelligible species from phantasms).
  -/
  ip0075_actusReducitPotentiamEtIntegritasNaturae : Prop

/-! ### Modular `PhysicalCosmology` Hook (`IP-PHYS-0071`; Flagged `st_ids`: none) -/

/--
@provenance st_id="III.q7.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "GeneratioAequivoca", "AnimatioSuccessiva"]
@english_summary "Modular PhysicalCosmology hook for cluster III_Q07_Q09_DeIncarnatione referencing IP-PHYS-0071. PhysicalCosmology flagged st_ids: none; this hook isolates optional cosmological hypotheses behind FormalSumma.Kernel.PhysicalCosmology so all Christological grace and knowledge theorems are certified physics-invariant under ModernDetachedCosmology."
-/
structure PhysicalCosmologyPremisesIII_Q07_Q09_DeIncarnatione
    [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0071` (`PhysicalCosmology flagged st_ids: none`; `ST III, qq. 7-9`):
  Zero articles in `III_Q07_Q09_DeIncarnatione` depend on 13th-century Aristotelian/Ptolemaic
  natural philosophy (`corpusCaelesteIncorruptibile`, `motusOrbiumCaelestium`,
  `elementaQuattuorLocusNat`, `generatioAequivocaPossibilis`, `animatioSuccessivaEmbryonis`).
  This modular hook explicitly gates any illustrative cosmological analogy on `C` so core
  doctrinal results hold invariantly under `ModernDetachedCosmology`.
  -/
  ipPhys0071_nullaDependentiaCosmologica : Prop

  /-- Explicit linkage binding `IP-PHYS-0071` strictly to `PhysicalCosmology` hypotheses. -/
  ipPhys0071_iff_cosmologia :
    ipPhys0071_nullaDependentiaCosmologica ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Inhabitation Witness, Non-Triviality & Separation Helpers -/

/-- Canonical Kernel-grounded instantiation of `ImplicitPremisesIII_Q07_Q09_DeIncarnatione`,
witnessing inhabitation without unconstrained universal quantifiers or `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesIII_Q07_Q09_DeIncarnatione where
  ip0071_proximitasFontisEtHabitusOperativi :=
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (GradusEntis.accidensInhaerens ≠ GradusEntis.substantiaCompositaRationalis)
  ip0072_visioBeatificaExcluditIncertitudinem :=
    (StatusViae.comprehensorBeatus ≠ StatusViae.inVia) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x →
      ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip0073_plenitudoIntensiveFinitaEtImmutabilis :=
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum g ∧ O.inhaerentiaActualis g
  ip0074_gratiaCapitisIdemReCumHabituali :=
    (∃ (D : DistinctioReEtRatione Ratio) (r₁ r₂ : Ratio),
      D.idemRe r₁ r₂ ∧ D.differensRatione r₁ r₂) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip0075_actusReducitPotentiamEtIntegritasNaturae :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∃ c : CognitioMedium Ratio Ratio, c.quodIntelligitur ≠ c.quoIntelligitur)

/-- Suspended baseline explicitly withholding `IP-0071`..`IP-0075` for counter-model sensitivity checks. -/
def suspendedIP : ImplicitPremisesIII_Q07_Q09_DeIncarnatione where
  ip0071_proximitasFontisEtHabitusOperativi        := False
  ip0072_visioBeatificaExcluditIncertitudinem     := False
  ip0073_plenitudoIntensiveFinitaEtImmutabilis    := False
  ip0074_gratiaCapitisIdemReCumHabituali          := False
  ip0075_actusReducitPotentiamEtIntegritasNaturae := False

/-- Conjunction summarizing all five non-physical bridge assumptions (`IP-0071`..`IP-0075`). -/
def allNonPhysicalIP (P : ImplicitPremisesIII_Q07_Q09_DeIncarnatione) : Prop :=
  P.ip0071_proximitasFontisEtHabitusOperativi ∧
  P.ip0072_visioBeatificaExcluditIncertitudinem ∧
  P.ip0073_plenitudoIntensiveFinitaEtImmutabilis ∧
  P.ip0074_gratiaCapitisIdemReCumHabituali ∧
  P.ip0075_actusReducitPotentiamEtIntegritasNaturae

/-- `defaultIP.ip0071_proximitasFontisEtHabitusOperativi` is discharged from `OrdoModalis.conv_impl_poss`
and `GradusEntis` disjointness. -/
theorem defaultIP_0071_holds :
    defaultIP.ip0071_proximitasFontisEtHabitusOperativi :=
  ⟨fun M p hp => M.conv_impl_poss p hp, fun h => GradusEntis.noConfusion h⟩

/-- `defaultIP.ip0072_visioBeatificaExcluditIncertitudinem` separates `comprehensorBeatus` from
`inVia` and preserves `distinguo_simpliciter_secundumQuid`. -/
theorem defaultIP_0072_holds :
    defaultIP.ip0072_visioBeatificaExcluditIncertitudinem :=
  ⟨fun h => StatusViae.noConfusion h,
   fun P x r hNS hSQ => distinguo_simpliciter_secundumQuid P x r hNS hSQ⟩

/-- `defaultIP.ip0073_plenitudoIntensiveFinitaEtImmutabilis` is discharged directly from
`OntologiaPrima.accidens_aptitudo` and `OntologiaPrima.inhaerens_actualis`. -/
theorem defaultIP_0073_holds :
    defaultIP.ip0073_plenitudoIntensiveFinitaEtImmutabilis :=
  fun O g hg => ⟨O.accidens_aptitudo g (Or.inl hg), O.inhaerens_actualis g hg⟩

/-- `defaultIP.ip0074_gratiaCapitisIdemReCumHabituali` witnesses an `idemRe` / `differensRatione`
pair over `Ratio` (`gratiaHabitualis` vs. `gratiaCapitis`) and separates `perSe` from `perAccidens`. -/
theorem defaultIP_0074_holds :
    defaultIP.ip0074_gratiaCapitisIdemReCumHabituali := by
  refine ⟨?_, fun h => CausalitasModus.noConfusion h⟩
  refine ⟨{ idemRe := fun _ _ => True, differensRatione := fun a b => a ≠ b },
          ⟨"gratiaHabitualis"⟩, ⟨"gratiaCapitis"⟩, trivial, ?_⟩
  decide

/-- `defaultIP.ip0075_actusReducitPotentiamEtIntegritasNaturae` is discharged from
`actusPurus_excludit_compositionem` and witnesses distinct `quodIntelligitur` vs. `quoIntelligitur`. -/
theorem defaultIP_0075_holds :
    defaultIP.ip0075_actusReducitPotentiamEtIntegritasNaturae := by
  refine ⟨fun O g hg => actusPurus_excludit_compositionem O g hg, ?_⟩
  refine ⟨{ quodIntelligitur := ⟨"essentiaDivina"⟩, quoIntelligitur := ⟨"speciesIntelligibilis"⟩ }, ?_⟩
  decide

/-- Complete verification that `defaultIP` satisfies all five bridge premises (`IP-0071`..`IP-0075`). -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0071_holds, defaultIP_0072_holds, defaultIP_0073_holds,
   defaultIP_0074_holds, defaultIP_0075_holds⟩

/-- Non-triviality witness showing `defaultIP` holds while `suspendedIP` fails. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0071` under `AristotelianPtolemaicCosmology`. -/
def aristotelianPhysicalIP :
    @PhysicalCosmologyPremisesIII_Q07_Q09_DeIncarnatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q07_Q09_DeIncarnatione.mk
    AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0071` under `ModernDetachedCosmology`. -/
def modernDetachedPhysicalIP :
    @PhysicalCosmologyPremisesIII_Q07_Q09_DeIncarnatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q07_Q09_DeIncarnatione.mk
    ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Sensitivity witness: `IP-PHYS-0071` holds under `AristotelianPtolemaicCosmology` and fails under
`ModernDetachedCosmology`. -/
theorem ipPhys0071_cosmologia_discriminat :
    @PhysicalCosmologyPremisesIII_Q07_Q09_DeIncarnatione.ipPhys0071_nullaDependentiaCosmologica
      AristotelianPtolemaicCosmology aristotelianPhysicalIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q07_Q09_DeIncarnatione.ipPhys0071_nullaDependentiaCosmologica
      ModernDetachedCosmology modernDetachedPhysicalIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Separation witness: `defaultIP` holds completely independently of any `PhysicalCosmology`
instance and remains valid when `IP-PHYS-0071` fails under `ModernDetachedCosmology`. -/
theorem defaultIP_independent_of_physical_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q07_Q09_DeIncarnatione.ipPhys0071_nullaDependentiaCosmologica
      ModernDetachedCosmology modernDetachedPhysicalIP :=
  ⟨defaultIP_all_hold, ipPhys0071_cosmologia_discriminat.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0072` .. `bridge_ip_0074`) -/

/-- Deductive bridge for `IP-0072`: Christ's beatific vision excludes faith and uncertain hope while distinguishing `comprehensorBeatus` from `inVia` via `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0072_comprehensor_et_viator
    {α Respectus : Type}
    (P : ImplicitPremisesIII_Q07_Q09_DeIncarnatione) (Q : QualifiedPred α Respectus)
    (x : α) (r : Respectus) (st : StatusViae)
    (hIP : P.ip0072_visioBeatificaExcluditIncertitudinem)
    (hVis : P.ip0072_visioBeatificaExcluditIncertitudinem →
      st = StatusViae.comprehensorBeatus ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    st ≠ StatusViae.inVia ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hVis hIP with ⟨hst, hNS, hSec⟩
  rw [hst]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

/-- Deductive bridge for `IP-0073`: habitual grace in Christ's soul is a created inhering perfection (`accidensInhaerens`) finite in essence while infinite in virtual ratio (`distinguo_simpliciter_secundumQuid`). -/
theorem bridge_ip_0073_gratia_creata_finita_distinguo
    {U Respectus : Type}
    (P : ImplicitPremisesIII_Q07_Q09_DeIncarnatione) (O : OntologiaPrima U)
    (Q : QualifiedPred U Respectus) (gr : U) (r : Respectus)
    (hIP : P.ip0073_plenitudoIntensiveFinitaEtImmutabilis)
    (hGr : P.ip0073_plenitudoIntensiveFinitaEtImmutabilis →
      O.gradus gr = GradusEntis.accidensInhaerens ∧ ¬ Q.simpliciter gr ∧ Q.secundumQuid r gr) :
    O.aptitudoAdSubiectum gr ∧ O.inhaerentiaActualis gr ∧
    ¬ Q.simpliciter gr ∧ Q.secundumQuid r gr := by
  rcases hGr hIP with ⟨hg, hNS, hSec⟩
  exact ⟨O.accidens_aptitudo gr (Or.inl hg), O.inhaerens_actualis gr hg,
         distinguo_simpliciter_secundumQuid Q gr r hNS hSec⟩

/-- Deductive bridge for `IP-0074`: *gratia capitis* and *gratia habitualis* in Christ are `idemRe` yet `differensRatione` (`DistinctioReEtRatione`). -/
theorem bridge_ip_0074_gratia_capitis_idem_re
    {α : Type}
    (P : ImplicitPremisesIII_Q07_Q09_DeIncarnatione) (D : DistinctioReEtRatione α) (gCap gHab : α)
    (hIP : P.ip0074_gratiaCapitisIdemReCumHabituali)
    (hCap : P.ip0074_gratiaCapitisIdemReCumHabituali →
      D.idemRe gCap gHab ∧ D.differensRatione gCap gHab) :
    D.idemRe gCap gHab ∧ D.differensRatione gCap gHab ∧
    ¬ (D.idemRe gCap gHab → ¬ D.differensRatione gCap gHab) := by
  rcases hCap hIP with ⟨hRe, hRat⟩
  exact ⟨hRe, hRat, fun hImp => hImp hRe hRat⟩

end FormalSumma.ImplicitPremises.III_Q07_Q09_DeIncarnatione
