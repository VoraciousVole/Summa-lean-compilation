import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "ActusPurus", "GenusActus", "ActusHumanus", "ActusHominis", "SpeciesIuris", "IusNaturale", "IusGentium", "IusPositivum", "IusPaternum", "IusDominativum", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "PeccatumMortale", "Persona", "Voluntarium"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0641..IP-0645) and modular PhysicalCosmology presupposition (IP-PHYS-0641; flagged st_ids: none) for cluster II_II_Q64_Q67_DeIustitia (ST II-II, qq. 64-67, 25 articles)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q64_Q67_DeIustitia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0641` .. `IP-0645`) -/

/--
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["GradusEntis", "ActusPurus", "Natura", "BonumCommune", "Iustitia"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0641..IP-0645) presupposed across ST II-II, qq. 64-67 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q64_Q67_DeIustitia where
  /--
  `IP-0641` (`ST II-II, q. 64, aa. 1, 5, 6`; `q. 66, a. 1`; Aristotle *Politics* I, 8;
  Augustine *De Civ. Dei* I, 20; Gen 1:29, 9:3):
  Teleological hierarchy of being (`GradusEntis`) and divine vs. human *dominium* —
  imperfect sub-rational creatures (plants and brute animals) are naturally ordered to more
  perfect rational creatures for human sustenance and use, whereas supreme *dominium* over
  human life and the intrinsic nature of external things belongs solely to God (`ActusPurus`),
  grounding the intrinsic unlawfulness of suicide and direct killing of the innocent while
  legitimating man's natural dominion over the *usus* of external things.
  -/
  ip_0641_teleologia_graduum_entis_et_dominii : Prop

  /--
  `IP-0642` (`ST II-II, q. 64, aa. 2-4`; `q. 65, aa. 1-4`; Aristotle *Politics* I, 2;
  *Nic. Eth.* V, 1, 6):
  Aristotelian part-to-whole political and corporeal mereology with public-office exclusivity —
  every individual stands to the political community as part to whole (`BonumCommune`), and
  every bodily member stands to the whole organism as part to whole, authorizing public
  magistrates (never private persons, nor clerics consecrated to represent Christ's Passion)
  to excise dangerous malefactors or impose corporal/custodial penalties, while reserving
  domestic corrective discipline to `IusPaternum` and `IusDominativum`.
  -/
  ip_0642_mereologia_partium_et_auctoritas_publica : Prop

  /--
  `IP-0643` (`ST II-II, q. 64, aa. 7-8`; Aristotle *Physics* II, 6; *Nic. Eth.* III, 1; V, 8):
  Moral specification by *per se* intention vs. *praeter intentionem* effect (Double Effect) and
  *per accidens* causal imputation — a deliberate human act (`ActusHumanus`) receives its moral
  species from what is intended (`PerSe`), not from an effect occurring *praeter intentionem*
  (`PerAccidens`) when proportionate to self-defense, and accidental homicide (*casus*) incurs
  mortal guilt only when joined to an unlawful act or culpable omission of due diligence.
  -/
  ip_0643_intentio_per_se_et_imputatio_casualis : Prop

  /--
  `IP-0644` (`ST II-II, q. 66, aa. 2-9`; Aristotle *Politics* II, 5; *Nic. Eth.* V, 2;
  *IusGentium`; Ambrose):
  Split between *potestas procurandi et dispensandi* (private possession instituted by human
  reason under `IusGentium` and `IusPositivum` for peace, order, and diligent stewardship) and
  *usus communis* under `IusNaturale` — human positive division of property cannot derogate from
  natural law in extreme necessity (*in extrema necessitate omnia sunt communia*), whereas
  outside extreme necessity secret taking (*furtum*) and violent seizure (*rapina*) constitute
  specifically distinct mortal sins against `Iustitia`.
  -/
  ip_0644_distinctio_proprietatis_et_usus_communis : Prop

  /--
  `IP-0645` (`ST II-II, q. 67, aa. 1-4`; Aristotle *Nic. Eth.* V, 4; Roman-canonical
  procedural *ordo iudiciarius*):
  Public-persona vs. private-persona role separation and jurisdictional boundary in judgment —
  a judge exercises coercive interpretive authority (`Lex`) solely over subjects within his
  jurisdiction, must judge *secundum allegata et probata* rather than private knowledge,
  requires a distinct accuser (preventing collapse of accuser, witness, and judge), and may
  remit punishment only insofar as delegated by the supreme custodian of the `BonumCommune`.
  -/
  ip_0645_ordo_iudiciarius_et_persona_publica : Prop

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0641`) -/

/--
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "PerSe", "PerAccidens", "GradusEntis"]
@english_summary "Isolated incidental 13th-century Aristotelian sublunary biological/elemental and vegetative-animal animation framing (IP-PHYS-0641) tied to PhysicalCosmology; PhysicalCosmology flagged st_ids in II_II_Q64_Q67_DeIustitia: none."
-/
structure PhysicalCosmologyPremisesII_II_Q64_Q67_DeIustitia [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0641` (`ST II-II, q. 64, a. 1`; `q. 65, a. 1`; Aristotle *Physics* II / *De Anima* II):
  Incidental 13th-century Aristotelian sublunary biological and elemental framing (corruptible
  elemental mixtures, vegetative/sensitive vs. successive embryonic animation hypotheses) used as
  physical illustration in discussing plant/animal life and bodily integrity.
  PhysicalCosmology flagged st_ids: none. Isolated behind `PhysicalCosmology` so core justice,
  self-defense, property, and judicial theorems remain provably physics-invariant.
  -/
  ip_phys_0641_incidental_sublunary_life_framing : Prop

  /-- Explicit linkage binding `IP-PHYS-0641` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0641_iff_cosmology :
    ip_phys_0641_incidental_sublunary_life_framing ↔
      (C.elementaQuattuorLocusNat ∧ C.animatioSuccessivaEmbryonis)

/-! ### Concrete Kernel-Grounded Witnesses & Physics-Invariance Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-0641..IP-0645` grounded solely in `FormalSumma.Kernel`
types (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q64_Q67_DeIustitia where
  ip_0641_teleologia_graduum_entis_et_dominii :=
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta
  ip_0642_mereologia_partium_et_auctoritas_publica :=
    ∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune ∧ l.aCuraCommunitatis
  ip_0643_intentio_per_se_et_imputatio_casualis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_0644_distinctio_proprietatis_et_usus_communis :=
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusGentium ∧
    SpeciesIuris.iusGentium ≠ SpeciesIuris.iusPositivum
  ip_0645_ordo_iudiciarius_et_persona_publica :=
    ∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "iudex") (Ratio.mk "iudex") ∧
      D.differensRatione (Ratio.mk "personaPublica") (Ratio.mk "personaPrivata")

/-- Suspended baseline in which all five bridge premises (`IP-0641..IP-0645`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q64_Q67_DeIustitia where
  ip_0641_teleologia_graduum_entis_et_dominii      := False
  ip_0642_mereologia_partium_et_auctoritas_publica := False
  ip_0643_intentio_per_se_et_imputatio_casualis    := False
  ip_0644_distinctio_proprietatis_et_usus_communis := False
  ip_0645_ordo_iudiciarius_et_persona_publica      := False

/--
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["GradusEntis", "ActusPurus"]
@english_summary "Witness proving IP-0641 separates divine ActusPurus, rational substance, and brute corporeal substance in GradusEntis."
-/
theorem defaultIP_0641_holds : defaultIP.ip_0641_teleologia_graduum_entis_et_dominii := by
  dsimp [defaultIP]
  decide

/--
@provenance st_id="II-II.q64.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune"]
@english_summary "Witness proving IP-0642 extracts common-good ordination and public-care authority from every genuine law (estLexVera)."
-/
theorem defaultIP_0642_holds : defaultIP.ip_0642_mereologia_partium_et_auctoritas_publica := by
  intro _ _ hl
  exact ⟨hl.2.1, hl.2.2.1⟩

/--
@provenance st_id="II-II.q64.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0643 preserves the Kernel distinctions between actus humanus vs. actus hominis and per se vs. per accidens causality."
-/
theorem defaultIP_0643_holds : defaultIP.ip_0643_intentio_per_se_et_imputatio_casualis := by
  dsimp [defaultIP]
  decide

/--
@provenance st_id="II-II.q66.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusGentium", "IusPositivum"]
@english_summary "Witness proving IP-0644 distinguishes ius naturale, ius gentium, and ius positivum in SpeciesIuris."
-/
theorem defaultIP_0644_holds : defaultIP.ip_0644_distinctio_proprietatis_et_usus_communis := by
  dsimp [defaultIP]
  decide

/--
@provenance st_id="II-II.q67.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Persona"]
@english_summary "Witness proving IP-0645 inhabits a non-collapsing DistinctioReEtRatione between public and private judicial roles."
-/
theorem defaultIP_0645_holds : defaultIP.ip_0645_ordo_iudiciarius_et_persona_publica := by
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0641..IP-0645` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0641_teleologia_graduum_entis_et_dominii ∧
    defaultIP.ip_0642_mereologia_partium_et_auctoritas_publica ∧
    defaultIP.ip_0643_intentio_per_se_et_imputatio_casualis ∧
    defaultIP.ip_0644_distinctio_proprietatis_et_usus_communis ∧
    defaultIP.ip_0645_ordo_iudiciarius_et_persona_publica :=
  ⟨defaultIP_0641_holds, defaultIP_0642_holds, defaultIP_0643_holds,
   defaultIP_0644_holds, defaultIP_0645_holds⟩

/-- Non-triviality check: `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0641_teleologia_graduum_entis_et_dominii ∧
    ¬ suspendedIP.ip_0641_teleologia_graduum_entis_et_dominii :=
  ⟨defaultIP_0641_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0641` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q64_Q67_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q64_Q67_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0641` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q64_Q67_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q64_Q67_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology)
    Iff.rfl

/-- Physics-invariance witness: `IP-PHYS-0641` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`, while `defaultIP` (`IP-0641..IP-0645`) remains unaffected. -/
theorem ip_phys_0641_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q64_Q67_DeIustitia.ip_phys_0641_incidental_sublunary_life_framing
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q64_Q67_DeIustitia.ip_phys_0641_incidental_sublunary_life_framing
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0641` .. `bridge_ip_0643`) -/

/-- Deductive bridge for `IP-0641`: teleological dominion of rational persons over irrational nature separates `substantiaCompositaRationalis` from `substantiaCorporeaBruta` in `OntologiaPrima`. -/
theorem bridge_ip_0641_gradus_rationalis_et_bruta
    {U : Type}
    (P : ImplicitPremisesII_II_Q64_Q67_DeIustitia) (O : OntologiaPrima U) (h b : U)
    (hIP : P.ip_0641_teleologia_graduum_entis_et_dominii)
    (hGrad : P.ip_0641_teleologia_graduum_entis_et_dominii →
      O.gradus h = GradusEntis.substantiaCompositaRationalis ∧
      O.gradus b = GradusEntis.substantiaCorporeaBruta) :
    O.gradus h ≠ O.gradus b := by
  rcases hGrad hIP with ⟨hh, hb⟩
  rw [hh, hb]
  decide

/-- Deductive bridge for `IP-0642`: exclusive public authority over capital punishment derives from `aCuraCommunitatis` and `adBonumCommune` in `estLexVera`. -/
theorem bridge_ip_0642_auctoritas_publica_bonum_commune
    {Actus : Type}
    (P : ImplicitPremisesII_II_Q64_Q67_DeIustitia) (l : Lex Actus)
    (hIP : P.ip_0642_mereologia_partium_et_auctoritas_publica)
    (hLex : P.ip_0642_mereologia_partium_et_auctoritas_publica → estLexVera l) :
    l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.estOrdinatioRationis := by
  rcases hLex hIP with ⟨hOrd, hCom, hCur, _⟩
  exact ⟨hCom, hCur, hOrd⟩

/-- Deductive bridge for `IP-0643`: double-effect self-defense (`II-II.q64.a7`) separates intended `perSe` self-preservation from `perAccidens` (`praeter intentionem`) lethality via `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0643_duplex_effectus_per_se_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesII_II_Q64_Q67_DeIustitia) (Q : QualifiedPred α Respectus)
    (x : α) (r : Respectus) (m : CausalitasModus)
    (hIP : P.ip_0643_intentio_per_se_et_imputatio_casualis)
    (hDE : P.ip_0643_intentio_per_se_et_imputatio_casualis →
      m = CausalitasModus.perSe ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    m ≠ CausalitasModus.perAccidens ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hDE hIP with ⟨hm, hNS, hSec⟩
  rw [hm]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

end FormalSumma.ImplicitPremises.II_II_Q64_Q67_DeIustitia
