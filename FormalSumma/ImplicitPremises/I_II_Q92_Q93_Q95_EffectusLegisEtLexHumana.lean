import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q92.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "PerSe", "Intentio", "Virtus", "Lex", "BonumCommune", "Ratio", "Esse", "LexAeterna", "Substantia", "Participatio", "Motus", "Natura", "Habitus", "Iustitia", "Determinatio", "Conveniens", "LexDivina", "LexHumana", "Ius", "IusPositivum", "IusGentium", "CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0921..IP-0925) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0921; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana (ST I-II, qq. 92, 93, 95, 12 articles on the effects of law, the eternal law, and human law)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0921` .. `IP-0925`) -/

/--
@provenance st_id="I-II.q92.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Lex", "BonumCommune", "Simpliciter", "SecundumQuid", "Intentio", "Habitus", "Iustitia"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0921 through IP-0925) presupposed across ST I-II, qq. 92, 93, and 95 so that downstream Adjudicated theorems take them as explicit structure hypotheses."
-/
structure ImplicitPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana where
  /--
  `IP-0921` (`ST I-II, q. 92, aa. 1-2`; Aristotle *Nic. Eth.* II.1, II.6, V.1, *Politics* I,
  III.2; Augustine *Confess.* III, *Contra duas Epist. Pelag.* II; Isidore *Etym.* V.19):
  Virtue-obedience teleology, part-whole civic proportion, and generic act-effect mapping —
  the virtue of any subordinate power or citizen consists in being well-subjected to its ruler
  (*ratio* / *praesidens*), and `Virtus` is that which makes its possessor good. Because a
  citizen is part of the political whole, human goodness requires proportion to `BonumCommune`:
  a lawgiver's `Intentio` aimed at true common good under divine justice makes subjects good
  `Simpliciter`, whereas tyrannical law makes them good only `SecundumQuid` (relative to that
  regime, as a "good robber"). Habituation (*assuetudo*) causes acquired virtue and disposes to
  or preserves infused virtue. Deliberate acts (`GenusActus.actusHumanus`) partition *ex genere*
  into virtuous (*imperare*), vicious (*vetare*), and indifferent (*permittere*), with public
  coercion (*punire* via *timor poenae*) reserved exclusively to the law's minister.
  -/
  ip_0921_virtue_obedience_and_acts_of_law : Prop

  /--
  `IP-0922` (`ST I-II, q. 93, aa. 1-2`; Augustine *De Lib. Arb.* I.6, *De Vera Relig.* XXX-XXXI,
  *De Trin.* XV.14, *Qq. LXXXIII* qu. 46):
  Divine exemplarism, measure-truth asymmetry, and participatory irradiation — divine wisdom
  stands to created things as an artificer's exemplar (`Ratio` / idea) and to creaturely acts
  and motions as a governor's `LexAeterna`, which is one through unity of common order and
  appropriated to the *Verbum* without becoming personal. Whereas human intellect is measured
  by things, the divine intellect is the measure of things (`veritas` *secundum se*). Every
  rational creature knows `LexAeterna` not *in seipsa* (reserved to `StatusViae.comprehensorBeatus`)
  but through `Participatio` and *irradiatio* in its effects—at least in the common principles
  of natural law—without exercising practical judgment over it.
  -/
  ip_0922_divine_exemplarism_and_participatory_knowledge : Prop

  /--
  `IP-0923` (`ST I-II, q. 93, aa. 3-6`; Aristotle *Metaphysics* V, *Nic. Eth.* I, II.1;
  Augustine *De Civ. Dei* XIX.12, *De Catech. Rud.* XVIII; Rom. 13:1):
  Ordered-mover derivation and universal subjection via cognition or nature — in subordinated
  movers, secondary plans of government derive their moving efficacy from the first governor's
  `LexAeterna` insofar as they partake of right reason (unjust law being *violentia* that
  retains only derivative *potestas*). Divine Essence and Persons are `LexAeterna` itself rather
  than subject to it, whereas all created *necessaria* (having a cause of necessity) and
  *contingentia naturalia* are subject via imprinted intrinsic active principles (even natural
  defects falling under universal providence). Rational creatures are subject both by cognition
  and inward motive principle, with *passio* (just sanction) supplying what *actio* lacks in
  the wicked while sin never destroys the entire good of `Natura`.
  -/
  ip_0923_ordered_movers_and_universal_subjection : Prop

  /--
  `IP-0924` (`ST I-II, q. 95, aa. 1-2`; Aristotle *Politics* I.2, *Nic. Eth.* V.7, VI.11,
  *Rhetoric* I.1; Isidore *Etym.* V.4, 20; Augustine *De Lib. Arb.* I.5; Cicero *Rhet.* II):
  Anthropological pedagogical incompleteness, rule-of-law superiority, and dual derivation from
  natural law — unlike brute animals furnished with ready sufficiency, man receives only natural
  aptitude for `Virtus` alongside reason and hands, requiring external *disciplina* (paternal
  admonition for the well-disposed, coercive `LexHumana` via *timor poenae* for the protervous,
  lest reason serve lust and cruelty). General law surpasses arbitrary judicial discretion due
  to scarcity of wise judges, long deliberative foresight, and universal/future impartiality.
  `LexHumana` possesses legal force only insofar as derived from natural law—either as
  `DerivatioLegis.conclusioExPrincipiis` (retaining natural vigor) or as
  `DerivatioLegis.determinatio` (vigor from human law alone, guided by undemonstrated maxims
  of the prudent).
  -/
  ip_0924_pedagogical_necessity_and_dual_derivation : Prop

  /--
  `IP-0925` (`ST I-II, q. 95, aa. 3-4`; Aristotle *Physics* II, *Politics* I.2, III.10;
  Isidore *Etym.* II.10, V.4-9, 21; Cicero *De Offic.*):
  End-proportioned hylomorphic form and *per se* essential division of human law — whatever is
  for an end and ruled by a higher measure receives a form proportionate to that end and
  measure (*Phys.* II, saw analogy), grounding Isidore's qualities of positive law under
  `LexDivina` (*honesta* / religion), natural law (*iusta*, *possibilis*, *secundum
  consuetudinem*, *loco temporique conveniens* / discipline), and human utility (*necessaria*,
  *utilis*, *manifesta*, `BonumCommune`). Moreover, `PerSe` division tracks notes intrinsic to
  the `Ratio` of `LexHumana`, yielding divisions by `DerivatioLegis` (`SpeciesIuris.iusGentium`
  from man's social nature vs. civil `SpeciesIuris.iusPositivum`), civic offices for
  `BonumCommune`, constitutional regimes (monarchy, aristocracy, oligarchy, democracy, and
  mixed regime; excluding tyranny), and subject-matter of directed acts.
  -/
  ip_0925_teleological_form_and_per_se_division : Prop

  /-- Bridge rule tying `IP-0921` to `QualifiedPred` (`Simpliciter` vs. `SecundumQuid` goodness induced by law) and `GenusActus` (`actusHumanus` vs. `actusHominis`). -/
  bridge_ip_0921_effectus_legis :
    ip_0921_virtue_obedience_and_acts_of_law →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

  /-- Bridge rule tying `IP-0922` to `StatusViae` (`comprehensorBeatus` vs. `inVia`) and `OntologiaPrima` (uncreated `ActusPurus` as measure). -/
  bridge_ip_0922_cognitio_legis_aeternae :
    ip_0922_divine_exemplarism_and_participatory_knowledge →
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)

  /-- Bridge rule tying `IP-0923` to `Lex` / `estLexVera` (right-reason derivation from eternal law) and `OrdoModalis` (suppositional necessity of providence). -/
  bridge_ip_0923_derivatio_et_subiectio :
    ip_0923_ordered_movers_and_universal_subjection →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

  /-- Bridge rule tying `IP-0924` to `DerivatioLegis` (`conclusioExPrincipiis` vs. `determinatio`) and `Lex` (`estLexVera`). -/
  bridge_ip_0924_derivatio_duplici_modo :
    ip_0924_pedagogical_necessity_and_dual_derivation →
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.aCuraCommunitatis ∧ l.promulgatio)

  /-- Bridge rule tying `IP-0925` to `SpeciesIuris` (`iusGentium` vs. `iusPositivum`) and `CausalitasModus` (`perSe` vs. `perAccidens` division). -/
  bridge_ip_0925_divisio_per_se_iuris :
    ip_0925_teleological_form_and_per_se_division →
    (SpeciesIuris.iusGentium ≠ SpeciesIuris.iusPositivum) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0921`) -/

/--
@provenance st_id="I-II.q93.a4" locus="ad3" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "ElementumQuattuor", "LocusNaturalis", "Motus", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian celestial-permanence and heavy-body natural-place analogies (IP-PHYS-0921) behind FormalSumma.Kernel.PhysicalCosmology: permanence of incorruptible heavenly bodies as created necessaria (I-II.q93.a4 obj 3 & co/ad 3) and heavy bodies moving to and resting in their natural lower place by gravity (I-II.q93.a6 ad 3)."
-/
structure PhysicalCosmologyPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana
    [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0921` (`PhysicalCosmology flagged st_ids: none`; incidental analogies in
  `ST I-II, q. 93, a. 4, obj 3 & co/ad 3` and `q. 93, a. 6, ad 3`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical
  illustrations invoked analogically in the treatise on the eternal law:
  (1) `corpusCaelesteIncorruptibile` (`I-II.q93.a4 obj 3 / ad 3`): Aristotelian incorruptibility
      and sempiternal permanence of *corpora caelestia* cited as an example of created
      *necessaria* subject to divine providence; and
  (2) `elementaQuattuorLocusNat` (`I-II.q93.a6 ad 3`): sublunary four-element natural-place
      physics (*corpus grave gravitate quiescit in loco inferiori, per quam etiam ad locum ipsum
      movetur*) cited as an analogy for how the eternal law both directs and preserves rational
      creatures in beatitude or misery.
  All core legal, moral, and eternal-law theorems grounded in `IP-0921`..`IP-0925` remain
  invariant when these historical physics analogies are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0921_corpora_caelestia_et_gravitas_loci_naturalis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0921` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0921_iff_cosmologia :
    ip_phys_0921_corpora_caelestia_et_gravitas_loci_naturalis ↔
      (C.corpusCaelesteIncorruptibile ∧ C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0921`..`IP-0925` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana where
  ip_0921_virtue_obedience_and_acts_of_law :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0922_divine_exemplarism_and_participatory_knowledge :=
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)
  ip_0923_ordered_movers_and_universal_subjection :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_0924_pedagogical_necessity_and_dual_derivation :=
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.aCuraCommunitatis ∧ l.promulgatio)
  ip_0925_teleological_form_and_per_se_division :=
    (SpeciesIuris.iusGentium ≠ SpeciesIuris.iusPositivum) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  bridge_ip_0921_effectus_legis       := id
  bridge_ip_0922_cognitio_legis_aeternae := id
  bridge_ip_0923_derivatio_et_subiectio := id
  bridge_ip_0924_derivatio_duplici_modo := id
  bridge_ip_0925_divisio_per_se_iuris   := id

/-- Suspended baseline in which all five bridge premises (`IP-0921`..`IP-0925`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana where
  ip_0921_virtue_obedience_and_acts_of_law               := False
  ip_0922_divine_exemplarism_and_participatory_knowledge := False
  ip_0923_ordered_movers_and_universal_subjection        := False
  ip_0924_pedagogical_necessity_and_dual_derivation      := False
  ip_0925_teleological_form_and_per_se_division          := False
  bridge_ip_0921_effectus_legis        := False.elim
  bridge_ip_0922_cognitio_legis_aeternae := False.elim
  bridge_ip_0923_derivatio_et_subiectio := False.elim
  bridge_ip_0924_derivatio_duplici_modo := False.elim
  bridge_ip_0925_divisio_per_se_iuris   := False.elim

/-- Conjunction summarizing the complete `IP-0921`..`IP-0925` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana) : Prop :=
  P.ip_0921_virtue_obedience_and_acts_of_law ∧
  P.ip_0922_divine_exemplarism_and_participatory_knowledge ∧
  P.ip_0923_ordered_movers_and_universal_subjection ∧
  P.ip_0924_pedagogical_necessity_and_dual_derivation ∧
  P.ip_0925_teleological_form_and_per_se_division

/--
@provenance st_id="I-II.q92.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Virtus", "Lex"]
@english_summary "Witness proving IP-0921 preserves the simpliciter vs. secundum quid distinction for legal effects and separates deliberate human acts from acts of man."
-/
theorem defaultIP_0921_holds :
    defaultIP.ip_0921_virtue_obedience_and_acts_of_law :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="I-II.q93.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexAeterna", "Participatio", "Ratio"]
@english_summary "Witness proving IP-0922 separates earthly knowledge via irradiation (inVia) from vision of the eternal law in itself (comprehensorBeatus) and preserves divine simplicity."
-/
theorem defaultIP_0922_holds :
    defaultIP.ip_0922_divine_exemplarism_and_participatory_knowledge :=
  ⟨fun h => StatusViae.noConfusion h,
   fun O g hg => actusPurus_excludit_compositionem O g hg⟩

/--
@provenance st_id="I-II.q93.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexAeterna", "Ratio", "BonumCommune"]
@english_summary "Witness proving IP-0923 extracts ordination of reason and common good from every genuine law and preserves suppositional modal order."
-/
theorem defaultIP_0923_holds :
    defaultIP.ip_0923_ordered_movers_and_universal_subjection :=
  ⟨fun _ hl => ⟨hl.1, hl.2.1⟩,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/--
@provenance st_id="I-II.q95.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "Determinatio", "Lex"]
@english_summary "Witness proving IP-0924 preserves the two-way DerivatioLegis distinction and extracts rightful authority and promulgation from genuine law."
-/
theorem defaultIP_0924_holds :
    defaultIP.ip_0924_pedagogical_necessity_and_dual_derivation :=
  ⟨fun h => DerivatioLegis.noConfusion h,
   fun _ hl => ⟨hl.2.2.1, hl.2.2.2⟩⟩

/--
@provenance st_id="I-II.q95.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusGentium", "IusPositivum", "PerSe"]
@english_summary "Witness proving IP-0925 separates ius gentium from civil positive right and preserves per se vs. per accidens division."
-/
theorem defaultIP_0925_holds :
    defaultIP.ip_0925_teleological_form_and_per_se_division :=
  ⟨fun h => SpeciesIuris.noConfusion h,
   fun h => CausalitasModus.noConfusion h⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0921`..`IP-0925` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0921_holds, defaultIP_0922_holds, defaultIP_0923_holds,
   defaultIP_0924_holds, defaultIP_0925_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0921` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana.mk
    AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0921` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana.mk
    ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0921` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0921_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana.ip_phys_0921_corpora_caelestia_et_gravitas_loci_naturalis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana.ip_phys_0921_corpora_caelestia_et_gravitas_loci_naturalis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core legal and eternal-law premises (`IP-0921`..`IP-0925`)
remain completely intact when `IP-PHYS-0921` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana.ip_phys_0921_corpora_caelestia_et_gravitas_loci_naturalis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0921_cosmology_sensitive.2⟩

/-- Helper lemma for `Adjudicated`: the essence of genuine law (`estLexVera`) holds independently of `PhysicalCosmology`. -/
theorem estLexVera_independent_of_physical_cosmology {Actus : Type}
    [C : PhysicalCosmology]
    (_Pphys : @PhysicalCosmologyPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana C)
    (l : Lex Actus)
    (hOrd : l.estOrdinatioRationis)
    (hCom : l.adBonumCommune)
    (hCur : l.aCuraCommunitatis)
    (hPro : l.promulgatio) :
    estLexVera l :=
  ⟨hOrd, hCom, hCur, hPro⟩

end FormalSumma.ImplicitPremises.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana
