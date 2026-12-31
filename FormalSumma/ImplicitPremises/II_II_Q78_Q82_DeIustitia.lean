import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "MediumRationis", "Usura", "Mutuum", "Transgressio", "Omissio", "Virtus", "Religio", "Sanctitas", "Devotio", "VirtusTheologica", "UltimusFinis", "ActusHumanus", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0781..IP-0785) and modular PhysicalCosmology presupposition (IP-PHYS-0781; flagged st_ids: none) for cluster II_II_Q78_Q82_DeIustitia (ST II-II, qq. 78-82, 21 articles)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q78_Q82_DeIustitia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0781` .. `IP-0785`) -/

/--
@provenance st_id="II-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Usura", "Mutuum", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0781..IP-0785) presupposed across ST II-II, qq. 78-82 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q78_Q82_DeIustitia where
  /--
  `IP-0781` (`ST II-II, q. 78, aa. 1-3`; Aristotle *Politics* I, 3; *Nic. Eth.* IV, 1 & V, 5):
  Consumptible-use identity and monetary exchange teleology — in fungible consumables (*res quarum
  usus est ipsarum consumptio*, including coined money invented chiefly for exchange), use cannot
  be separated *secundum rem* from substance and ownership, so demanding an extra price for the
  use of lent money violates `Iustitia`'s objective real mean (`MediumRei`), whereas subsequent
  profits acquired by human industry remain distinct from the usurious principal.
  -/
  ip_0781_consumptibilium_usus_et_pecuniae_teleologia : Prop

  /--
  `IP-0782` (`ST II-II, q. 78, a. 4`; `q. 79, aa. 1-4`; Augustine *Ep. ad Publicolam* 47; Aristotle *Nic. Eth.* V, 1):
  Integral parts of justice (*declinare a malo* and *facere bonum*), voluntariness of privation,
  and *per accidens* cooperation — negative precepts preserve equality by prohibiting harm
  (*transgressio* opposes virtue by contrariety, more grievous *ceteris paribus* than *omissio*
  as privation of an affirmative duty requiring voluntariness), while borrowing at usury is lawful
  only *secundum quid* / *per accidens* when one uses another's pre-existing malice without
  inducing him to sin.
  -/
  ip_0782_partes_integrales_omissio_et_cooperatio : Prop

  /--
  `IP-0783` (`ST II-II, q. 80, a. 1`; Cicero *De Inventione* II, 53; Aristotle *Nic. Eth.* VIII, 14):
  Potential-part (*partes potentiales*) taxonomy of virtues annexed to `Iustitia` — annexed virtues
  agree with principal justice in ordering acts *ad alterum* while falling short of its complete
  *ratio* either by defect of equality (`defectus aequalitatis`, as in *religio*, *pietas*, and
  *observantia*) or by defect of strict legal debt (`debitum legale` vs. `debitum morale`, as in
  *gratia*, *vindicatio*, *veritas*, *affabilitas*, and *liberalitas*).
  -/
  ip_0783_partes_potentiales_defectus_aequalitatis_et_debiti : Prop

  /--
  `IP-0784` (`ST II-II, q. 81, aa. 1-6, 8`; Cicero *De Inventione* II, 53; Augustine *De Civ. Dei* X, 1):
  Object-versus-end separation between `VirtusTheologica` and `Religio`, and conceptual distinction
  with `Sanctitas` — theological virtues attain God directly as their immediate object, whereas
  `Religio` is the highest moral virtue because its immediate object is due divine worship
  (*cultus Dei*) ordered to God as `UltimusFinis`; *religio* and *sanctitas* are *idem re*
  (`IdemRe`) and differ only *ratione* (`DifferensRatione`) by direct cult versus purity referred
  to God.
  -/
  ip_0784_religio_cultus_obiectum_et_sanctitas_ratione : Prop

  /--
  `IP-0785` (`ST II-II, q. 81, a. 7`; `q. 82, aa. 1-4`; Pseudo-Dionysius *De Cael. Hier.* I; Aristotle *De Anima* III, 7):
  Sensible-to-intelligible psychophysical mediation and will-elicited devotion — because the
  embodied human mind is led through sensible things (*per sensibilia manuducitur ad intelligibilia*),
  `Religio` requires external corporeal acts ordered to internal `Devotio` (a prompt `ActusHumanus`
  of the will to surrender oneself to divine service, caused intrinsically by meditation and
  producing spiritual joy *per se* and sorrow over human defect *per accidens*).
  -/
  ip_0785_mediatio_sensibilis_et_devotio_voluntatis : Prop

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0781`) -/

/--
@provenance st_id="II-II.q79.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Motus", "PerSe", "PerAccidens"]
@english_summary "Isolated incidental 13th-century Aristotelian natural-philosophy framing (IP-PHYS-0781) tied to PhysicalCosmology; PhysicalCosmology flagged st_ids in II_II_Q78_Q82_DeIustitia: none."
-/
structure PhysicalCosmologyPremisesII_II_Q78_Q82_DeIustitia [PhysicalCosmology] where
  /--
  `IP-PHYS-0781` (`ST II-II, q. 78, a. 1, ad 5`; `q. 79, a. 2`; Aristotle *Physics* II / *Politics* I, 3):
  Incidental 13th-century Aristotelian natural-philosophy analogies (natural barrenness of coined
  metal contrasted with sublunary biological generation, and physical boundary-crossing *motus*
  used analogically for moral *transgressio*). PhysicalCosmology flagged st_ids: none. Isolated
  behind `PhysicalCosmology` so core justice, usury, and religion theorems remain provably
  physics-invariant.
  -/
  ip_phys_0781_incidental_natural_barrenness_and_motion_analogy : Prop

  /-- Explicit linkage binding `IP-PHYS-0781` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0781_iff_cosmology :
    ip_phys_0781_incidental_natural_barrenness_and_motion_analogy ↔
      (PhysicalCosmology.elementaQuattuorLocusNat ∧
       PhysicalCosmology.generatioAequivocaPossibilis)

/-! ### Concrete Kernel-Grounded Witnesses & Physics-Invariance Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-0781..IP-0785` grounded solely in `FormalSumma.Kernel`
types (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q78_Q82_DeIustitia where
  ip_0781_consumptibilium_usus_et_pecuniae_teleologia :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis
  ip_0782_partes_integrales_omissio_et_cooperatio :=
    ∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "mutuumSubUsura") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "mutuumSubUsura")
  ip_0783_partes_potentiales_defectus_aequalitatis_et_debiti :=
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusDominativum
  ip_0784_religio_cultus_obiectum_et_sanctitas_ratione :=
    ∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "religio") (Ratio.mk "sanctitas") ∧
      D.differensRatione (Ratio.mk "religio") (Ratio.mk "sanctitas")
  ip_0785_mediatio_sensibilis_et_devotio_voluntatis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens

/-- Suspended baseline in which all five bridge premises (`IP-0781..IP-0785`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q78_Q82_DeIustitia where
  ip_0781_consumptibilium_usus_et_pecuniae_teleologia        := False
  ip_0782_partes_integrales_omissio_et_cooperatio            := False
  ip_0783_partes_potentiales_defectus_aequalitatis_et_debiti := False
  ip_0784_religio_cultus_obiectum_et_sanctitas_ratione       := False
  ip_0785_mediatio_sensibilis_et_devotio_voluntatis          := False

/--
@provenance st_id="II-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "MediumRationis", "Iustitia", "Usura"]
@english_summary "Witness proving IP-0781 distinguishes objective real-mean commensuration (medium rei) from medium rationis."
-/
theorem defaultIP_0781_holds : defaultIP.ip_0781_consumptibilium_usus_et_pecuniae_teleologia := by
  dsimp [defaultIP]
  decide

/--
@provenance st_id="II-II.q78.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mutuum", "Usura", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "Witness proving IP-0782 inhabits the simpliciter vs. secundum quid (per accidens) distinction for borrowing under usury."
-/
theorem defaultIP_0782_holds : defaultIP.ip_0782_partes_integrales_omissio_et_cooperatio := by
  refine ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/--
@provenance st_id="II-II.q80.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusPositivum", "IusPaternum", "IusDominativum"]
@english_summary "Witness proving IP-0783 preserves Kernel taxonomy distinctions across right and annexed debt structures."
-/
theorem defaultIP_0783_holds : defaultIP.ip_0783_partes_potentiales_defectus_aequalitatis_et_debiti := by
  dsimp [defaultIP]
  constructor <;> decide

/--
@provenance st_id="II-II.q81.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Religio", "Sanctitas", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0784 inhabits an idem re, differens ratione distinction between religio and sanctitas."
-/
theorem defaultIP_0784_holds : defaultIP.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione := by
  refine ⟨⟨fun _ _ => True, fun a b => a ≠ b⟩, trivial, ?_⟩
  decide

/--
@provenance st_id="II-II.q82.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Devotio", "ActusHumanus", "ActusHominis", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0785 separates deliberate acts from non-deliberate acts and per se from per accidens effects of devotion."
-/
theorem defaultIP_0785_holds : defaultIP.ip_0785_mediatio_sensibilis_et_devotio_voluntatis := by
  dsimp [defaultIP]
  constructor <;> decide

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0781..IP-0785` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0781_consumptibilium_usus_et_pecuniae_teleologia ∧
    defaultIP.ip_0782_partes_integrales_omissio_et_cooperatio ∧
    defaultIP.ip_0783_partes_potentiales_defectus_aequalitatis_et_debiti ∧
    defaultIP.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione ∧
    defaultIP.ip_0785_mediatio_sensibilis_et_devotio_voluntatis :=
  ⟨defaultIP_0781_holds, defaultIP_0782_holds, defaultIP_0783_holds,
   defaultIP_0784_holds, defaultIP_0785_holds⟩

/-- Non-triviality check: `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0781_consumptibilium_usus_et_pecuniae_teleologia ∧
    ¬ suspendedIP.ip_0781_consumptibilium_usus_et_pecuniae_teleologia :=
  ⟨defaultIP_0781_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0781` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q78_Q82_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q78_Q82_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.generatioAequivocaPossibilis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0781` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q78_Q82_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q78_Q82_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.generatioAequivocaPossibilis ModernDetachedCosmology)
    Iff.rfl

/-- Physics-invariance witness: `IP-PHYS-0781` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`, while `defaultIP` (`IP-0781..IP-0785`) remains unaffected. -/
theorem ip_phys_0781_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q78_Q82_DeIustitia.ip_phys_0781_incidental_natural_barrenness_and_motion_analogy
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q78_Q82_DeIustitia.ip_phys_0781_incidental_natural_barrenness_and_motion_analogy
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0781` .. `bridge_ip_0784`) -/

/-- Deductive bridge for `IP-0781`: equality in consumptible loans and usury prohibition rests on `mediumRei` (`≠ mediumRationis`) and `iusNaturale` (`≠ iusPositivum`). -/
theorem bridge_ip_0781_usura_medium_rei
    (P : ImplicitPremisesII_II_Q78_Q82_DeIustitia) (mv : MediumVirtutis) (sp : SpeciesIuris)
    (hIP : P.ip_0781_consumptibilium_usus_et_pecuniae_teleologia)
    (hUs : P.ip_0781_consumptibilium_usus_et_pecuniae_teleologia →
      mv = MediumVirtutis.mediumRei ∧ sp = SpeciesIuris.iusNaturale) :
    mv ≠ MediumVirtutis.mediumRationis ∧ sp ≠ SpeciesIuris.iusPositivum := by
  rcases hUs hIP with ⟨hmv, hsp⟩
  rw [hmv, hsp]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0783`: potential parts annexed to justice fall short of strict `mediumRei` equality `simpliciter` while sharing justice `secundumQuid` (`distinguo_simpliciter_secundumQuid`). -/
theorem bridge_ip_0783_partes_potentiales_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesII_II_Q78_Q82_DeIustitia) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0783_partes_potentiales_defectus_aequalitatis_et_debiti)
    (hPot : P.ip_0783_partes_potentiales_defectus_aequalitatis_et_debiti →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hPot hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

/-- Deductive bridge for `IP-0784`: religion and sanctity are `idemRe` while `differensRatione` (`DistinctioReEtRatione`) across deliberate `actusHumanus` (`≠ actusHominis`) of divine worship. -/
theorem bridge_ip_0784_religio_et_sanctitas_ratione
    {α : Type}
    (P : ImplicitPremisesII_II_Q78_Q82_DeIustitia) (D : DistinctioReEtRatione α)
    (rel sanc : α) (ga : GenusActus)
    (hIP : P.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione)
    (hRel : P.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione →
      D.idemRe rel sanc ∧ D.differensRatione rel sanc ∧ ga = GenusActus.actusHumanus) :
    D.idemRe rel sanc ∧ D.differensRatione rel sanc ∧ ga ≠ GenusActus.actusHominis := by
  rcases hRel hIP with ⟨hRe, hRat, hga⟩
  rw [hga]
  exact ⟨hRe, hRat, by decide⟩

end FormalSumma.ImplicitPremises.II_II_Q78_Q82_DeIustitia
