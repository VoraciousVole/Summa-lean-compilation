import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Religio", "Latria", "Ratio", "Intentio", "Attentio", "Beatitudo", "Adoratio", "Sacrificium", "Sacramentum", "Oblatio", "Primitiae", "IusNaturale", "Determinatio", "Iustitia", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "StatusViae"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0831, IP-0832, IP-0841, IP-0851, IP-0861) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0831; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q83_Q86_DeIustitia (ST II-II, qq. 83-86, 28 articles on acts of religion: prayer, adoration, sacrifice, oblations, and first-fruits)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q83_Q86_DeIustitia

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0831` .. `IP-0861`) -/

/--
@provenance st_id="II-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Ratio", "Desiderium", "Religio", "Latria", "Providentia", "PerSe", "PerAccidens", "NecessariumExSuppositione"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0831, IP-0832, IP-0841, IP-0851, IP-0861) presupposed across ST II-II, qq. 83-86 without embedding them silently inside Adjudicated theorem statements."
-/
structure ImplicitPremisesII_II_Q83_Q86_DeIustitia where
  /--
  `IP-0831` (`ST II-II, q. 83, aa. 1-4, 10-11`; Aristotle *De Anima* III.10, *Nic. Eth.* VI.2;
  John Damascene *De Fide Orth.* III.24; Augustine *Epist. ad Probam* 130):
  Practical-rational causality, secondary dispositive efficacy, and religious finality of prayer
  (*oratio*) — ordering means to an end belongs to practical `Ratio`, which acts as interpreter
  of the will's desire (*desiderium*) in presenting petitions to a superior. Prayer does not
  attempt to alter immutable divine `Providentia`, but functions as a secondary dispositive cause
  under `NecessariumExSuppositione` by which rational creatures (`substantiaCompositaRationalis`
  and `substantiaSeparataAngelus`) receive what God eternally ordained to grant through prayer.
  As an act of religion (`latria`), prayer is addressed to God alone as principal author of
  grace and `Beatitudo`, and to saints only as secondary intercessors.
  -/
  ip_0831_oratio_rationalis_et_causa_secunda : Prop

  /--
  `IP-0832` (`ST II-II, q. 83, aa. 5-9, 12-17`; Augustine *Epist. ad Probam* 130, *De Civ. Dei* X;
  Chrysostom; *1 Tim.* 2:1):
  Teleological ordering of petitions, composite-human signification, and attention-conditioned
  efficacy — determinate petition takes spiritual `Beatitudo` as its *per se* final object,
  admitting temporal goods only instrumentally (*secundum quid*) as ordered to salvation, and
  extending by charity to neighbors and enemies. Because the human suppliant in `StatusViae.inVia`
  is a soul-body composite (`substantiaCompositaRationalis`), interior `Intentio` and `Attentio`
  are *per se* essential to prayer's impetratory and meritorious value, while vocal signs and
  prolonged duration serve *secundum quid* to sustain devotion; impetration rests on faith and
  humility even where condign merit is absent.
  -/
  ip_0832_ordo_petitionum_intentio_et_attentio : Prop

  /--
  `IP-0841` (`ST II-II, q. 84, aa. 1-3`; John Damascene *De Fide Orth.* IV.12;
  Augustine *De Civ. Dei* X.1; Aristotle *Physics* IV.4):
  Interior-exterior unity of *adoratio* and divine non-spatiality — adoration is an act of
  `latria` directed exclusively to God's uncreated excellence, uniting a principal interior
  humiliation of mind (`idemRe` in the unified act of worship, `differensRatione` between
  interior reverence and bodily sign) with an exterior bodily gesture fitting composite human
  nature. Because God is incorporeal and omnipresent without local circumscription, adoration
  does not require a definite physical place *simpliciter* on God's part, though consecrated
  places are *conveniens* *quoad nos* to dispose the human mind to devotion.
  -/
  ip_0841_adoratio_interior_exterior_et_locus : Prop

  /--
  `IP-0851` (`ST II-II, q. 85, aa. 1-4`; Augustine *De Civ. Dei* X.5-6, X.19; *IusNaturale*):
  Natural-law signification of external *sacrificium* and primacy of interior oblation —
  offering sensible sacrifice to God belongs to `IusNaturale` because natural reason prompts
  composite human beings to signify their interior subjection and gratitude to the First
  Principle through sensible sacred signs (`Sacramentum` in the broad Augustinian sense).
  Yet outward sensible sacrifice derives its entire moral worth from the interior sacrifice of
  a contrite and devoted spirit (*simpliciter* vs. *secundum quid*), is owed strictly to God
  alone (`latria`), and binds all universally in interior disposition while particular ritual
  forms depend on divine or positive `Determinatio`.
  -/
  ip_0851_sacrificium_ius_naturale_et_interioritas : Prop

  /--
  `IP-0861` (`ST II-II, q. 86, aa. 1-4`; *1 Cor.* 9:13; *ST I-II*, q. 95, a. 2):
  Natural-vs.-positive `Determinatio` and lawful-dominion precondition in oblations (*oblationes*)
  and first-fruits (*primitiae*) — sustaining the ministers of divine worship and acknowledging
  God's universal lordship over temporal goods rest on a general dictate of `IusNaturale`,
  whereas specific quotas, occasions, and ceremonial rules (such as Mosaic first-fruits or
  voluntary vs. preceptual offerings) arise by positive `Determinatio` (`DerivatioLegis.determinatio`).
  Moreover, valid oblation presupposes rightful ownership (`Iustitia` / `MediumRei`) over the
  thing offered, excluding stolen or illicitly acquired property from acceptable worship.
  -/
  ip_0861_oblationes_determinatio_et_dominium_iustum : Prop

  /-- Bridge rule tying `IP-0831` to `CausalitasModus` (*per se* vs. *per accidens*) and `OrdoModalis` (`necessariumExSuppositione` -> `possibile`). -/
  bridge_ip_0831_causalitas_et_modalitas :
    ip_0831_oratio_rationalis_et_causa_secunda →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

  /-- Bridge rule tying `IP-0832` to `GenusActus` (`actusHumanus` vs. `actusHominis`), `StatusViae`, and `QualifiedPred` (*simpliciter* vs. *secundum quid*). -/
  bridge_ip_0832_actus_et_attentio :
    ip_0832_ordo_petitionum_intentio_et_attentio →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0841` to `DistinctioReEtRatione` (interior vs. exterior adoration) and `PerSeNotumStatus` (*quoad se* vs. *quoad nos* spatial convenience). -/
  bridge_ip_0841_adoratio_distinctio_et_quoad_nos :
    ip_0841_adoratio_interior_exterior_et_locus →
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "adoratio") (Ratio.mk "adoratio") ∧
      D.differensRatione (Ratio.mk "adoratio_interior") (Ratio.mk "adoratio_exterior")) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos)

  /-- Bridge rule tying `IP-0851` to `SpeciesIuris` (`iusNaturale` vs. `iusPositivum`) and `GradusEntis` (composite rational worshipper vs. pure act). -/
  bridge_ip_0851_sacrificium_ius_et_gradus :
    ip_0851_sacrificium_ius_naturale_et_interioritas →
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum) ∧
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.actusPurusDeus)

  /-- Bridge rule tying `IP-0861` to `DerivatioLegis` (`conclusioExPrincipiis` vs. `determinatio`), `MediumVirtutis` (`mediumRei` vs. `mediumRationis`), and `estLexVera`. -/
  bridge_ip_0861_determinatio_et_iustitia :
    ip_0861_oblationes_determinatio_et_dominium_iustum →
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0831`) -/

/--
@provenance st_id="II-II.q84.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Adoratio"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q83_Q86_DeIustitia (PhysicalCosmology flagged st_ids: none), isolating any incidental 13th-century Aristotelian cosmological or spatial-orientation analogies (such as praying eastward toward the rising heaven in ST II-II q. 84 a. 3 ad 3) behind FormalSumma.Kernel.PhysicalCosmology so core moral and juridical theorems remain physics-invariant."
-/
structure PhysicalCosmologyPremisesII_II_Q83_Q86_DeIustitia [PhysicalCosmology] where
  /--
  `IP-PHYS-0831` (`phys_cosmology_st_ids`: none across `ST II-II, qq. 83-86`; cf. incidental
  celestial-orientation and sublunary-place analogies such as praying toward the East as
  signifying the first motion of the heavens in `ST II-II, q. 84, a. 3, ad 3` and bodily
  fatigue framing in `q. 83, a. 14`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` (`corpusCaelesteIncorruptibile`,
  `motusOrbiumCaelestium`, `elementaQuattuorLocusNat`). All core theological, moral, and
  juridical premises of prayer, adoration, sacrifice, oblations, and first-fruits
  (`IP-0831`..`IP-0861`) remain strictly invariant when this slot is falsified under
  `ModernDetachedCosmology`.
  -/
  ip_phys_0831_analogiae_cosmologicae_religionis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0831` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0831_iff_cosmologia :
    ip_phys_0831_analogiae_cosmologicae_religionis ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.motusOrbiumCaelestium ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0831`..`IP-0861` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q83_Q86_DeIustitia where
  ip_0831_oratio_rationalis_et_causa_secunda :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_0832_ordo_petitionum_intentio_et_attentio :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0841_adoratio_interior_exterior_et_locus :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "adoratio") (Ratio.mk "adoratio") ∧
      D.differensRatione (Ratio.mk "adoratio_interior") (Ratio.mk "adoratio_exterior")) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos)
  ip_0851_sacrificium_ius_naturale_et_interioritas :=
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum) ∧
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.actusPurusDeus)
  ip_0861_oblationes_determinatio_et_dominium_iustum :=
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune)
  bridge_ip_0831_causalitas_et_modalitas := fun h => h
  bridge_ip_0832_actus_et_attentio := fun h => h
  bridge_ip_0841_adoratio_distinctio_et_quoad_nos := fun h => h
  bridge_ip_0851_sacrificium_ius_et_gradus := fun h => h
  bridge_ip_0861_determinatio_et_iustitia := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0831`..`IP-0861`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q83_Q86_DeIustitia where
  ip_0831_oratio_rationalis_et_causa_secunda          := False
  ip_0832_ordo_petitionum_intentio_et_attentio        := False
  ip_0841_adoratio_interior_exterior_et_locus         := False
  ip_0851_sacrificium_ius_naturale_et_interioritas    := False
  ip_0861_oblationes_determinatio_et_dominium_iustum  := False
  bridge_ip_0831_causalitas_et_modalitas              := fun h => False.elim h
  bridge_ip_0832_actus_et_attentio                    := fun h => False.elim h
  bridge_ip_0841_adoratio_distinctio_et_quoad_nos     := fun h => False.elim h
  bridge_ip_0851_sacrificium_ius_et_gradus            := fun h => False.elim h
  bridge_ip_0861_determinatio_et_iustitia             := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0831`..`IP-0861` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q83_Q86_DeIustitia) : Prop :=
  P.ip_0831_oratio_rationalis_et_causa_secunda ∧
  P.ip_0832_ordo_petitionum_intentio_et_attentio ∧
  P.ip_0841_adoratio_interior_exterior_et_locus ∧
  P.ip_0851_sacrificium_ius_naturale_et_interioritas ∧
  P.ip_0861_oblationes_determinatio_et_dominium_iustum

/--
@provenance st_id="II-II.q83.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Providentia", "PerSe", "PerAccidens", "NecessariumExSuppositione"]
@english_summary "Witness proving IP-0831 separates per se from per accidens causality and preserves suppositional necessity to possibility in secondary prayer causality."
-/
theorem defaultIP_0831_holds :
    defaultIP.ip_0831_oratio_rationalis_et_causa_secunda :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/--
@provenance st_id="II-II.q83.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Attentio", "StatusViae", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0832 separates deliberate human acts and wayfarer state while preserving simpliciter vs. secundum quid distinction for vocal and attentive prayer."
-/
theorem defaultIP_0832_holds :
    defaultIP.ip_0832_ordo_petitionum_intentio_et_attentio :=
  ⟨fun h => GenusActus.noConfusion h,
   fun h => StatusViae.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q84.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adoratio", "IdemRe", "DifferensRatione", "QuoadSe", "QuoadNos"]
@english_summary "Witness proving IP-0841 preserves the formal distinction between interior and exterior adoration and separates divine ubiquity quoad se from spatial convenience quoad nos."
-/
theorem defaultIP_0841_holds :
    defaultIP.ip_0841_adoratio_interior_exterior_et_locus := by
  refine ⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩, perSeNotum_quoadSe_non_semper_quoadNos⟩
  decide

/--
@provenance st_id="II-II.q85.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacrificium", "IusNaturale", "SubstantiaCompositaRationalis", "ActusPurus"]
@english_summary "Witness proving IP-0851 separates natural right from positive right and composite human worshippers from divine pure actuality."
-/
theorem defaultIP_0851_holds :
    defaultIP.ip_0851_sacrificium_ius_naturale_et_interioritas :=
  ⟨fun h => SpeciesIuris.noConfusion h,
   fun h => GradusEntis.noConfusion h⟩

/--
@provenance st_id="II-II.q86.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oblatio", "Determinatio", "Iustitia", "MediumRei", "Lex", "BonumCommune"]
@english_summary "Witness proving IP-0861 separates positive determination from principled conclusion, commutative justice's mediumRei from rational mean, and extracts common-good ordination from estLexVera."
-/
theorem defaultIP_0861_holds :
    defaultIP.ip_0861_oblationes_determinatio_et_dominium_iustum :=
  ⟨fun h => DerivatioLegis.noConfusion h,
   fun h => MediumVirtutis.noConfusion h,
   fun _ hl => ⟨hl.1, hl.2.1⟩⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0831`..`IP-0861` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0831_holds, defaultIP_0832_holds, defaultIP_0841_holds,
   defaultIP_0851_holds, defaultIP_0861_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0831` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q83_Q86_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q83_Q86_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0831` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q83_Q86_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q83_Q86_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0831` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0831_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q83_Q86_DeIustitia.ip_phys_0831_analogiae_cosmologicae_religionis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q83_Q86_DeIustitia.ip_phys_0831_analogiae_cosmologicae_religionis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core moral and juridical premises on prayer, adoration, sacrifice,
oblations, and first-fruits (`IP-0831`..`IP-0861`) remain completely intact when `IP-PHYS-0831` is
falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q83_Q86_DeIustitia.ip_phys_0831_analogiae_cosmologicae_religionis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0831_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q83_Q86_DeIustitia
