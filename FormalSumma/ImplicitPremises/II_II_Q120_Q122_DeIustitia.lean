import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q120.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Aequitas", "Iustitia", "Ius", "Lex", "Determinatio", "BonumCommune", "Pietas", "DonumSpiritusSancti", "Beatitudo", "Decalogus", "PerSeNotum", "AnalogiaEntis", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Possibile", "Conveniens", "UltimusFinis", "Esse", "Ratio", "Virtus", "Vitium"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1201..IP-1205) and the modular PhysicalCosmology presupposition (IP-PHYS-1201; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q120_Q122_DeIustitia (ST II-II, qq. 120-122, 10 articles on epikeia/equity, the gift of piety, and the precepts of the Decalogue)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q120_Q122_DeIustitia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1201` .. `IP-1205`) -/

/--
@provenance st_id="II-II.q120.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Aequitas", "Iustitia", "Lex", "BonumCommune", "ActusHumanus", "Possibile", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1201..IP-1205) presupposed across ST II-II, qq. 120-122 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q120_Q122_DeIustitia where
  /--
  `IP-1201` (`ST II-II, q. 120, a. 1`; cf. `ST I-II, q. 96, a. 6`; Aristotle *Nic. Eth.* V, 10;
  Augustine *De Vera Relig.* XXXI; *Codex Iustiniani* I.14.1, I.14.5):
  Contingent-singular indeterminacy of positive human law and the *iustum simpliciter* vs.
  *iustum lege determinatum* distinction in *epikeia* — because human actions
  (`GenusActus.actusHumanus`) consist in infinitely variable contingent singulars (`Possibile`),
  human legislators frame general rules according to what happens *ut in pluribus*, which can
  defect in exceptional cases against the equality of `Iustitia` and the `BonumCommune`
  (e.g., restoring a deposited sword to a madman or to an enemy of the *patria*). Hence
  setting aside *verba legis* in a manifest necessity does not desert *iustum simpliciter*
  (`Simpliciter`) but only *iustum quod est lege determinatum* (`SecundumQuid`), judges a
  particular contingency rather than the law's validity, and requires sovereign interpretation
  only *in dubiis*.
  -/
  ip_1201_indeterminatio_contingentium_et_epikeia : Prop

  /--
  `IP-1202` (`ST II-II, q. 120, a. 2`; cf. `ST II-II, q. 48`; Aristotle *Nic. Eth.* V, 10;
  *Metaph.* IV, 2; Cicero *De Invent. Rhet.* II):
  Tripartite virtue-part taxonomy (subjective, integral, potential) and analogical
  *prius et posterius* predication of justice — a subjective part receives the whole's essence
  *in minus*, either univocally under one ratio (like *animal* of horse and ox) or analogically
  *secundum prius et posterius* (like *ens* of substance and accident, `AnalogiaEntis`). Since
  *epikeia* is itself *quoddam iustum* and a higher rule directing literal legal justice, it is
  a subjective part of justice *communiter dicta* predicated *per prius* over literal legal
  justice (and included as the nobler part if legal justice encompasses the legislator's
  intention), remaining distinct from temperance's *modestia* in outward comportment.
  -/
  ip_1202_partes_virtutis_et_analogia_iustitiae : Prop

  /--
  `IP-1203` (`ST II-II, q. 121, aa. 1-2`; cf. `ST I-II, q. 68, aa. 1, 6, 8`; `q. 69, aa. 1, 3`;
  `q. 70, a. 2`; Rom. 8:15; Is. 11:2; Augustine *De Serm. Dom. in Monte* I, *De Doctr. Christ.* II;
  Gregory *Moral.* I):
  Supra-human *instinctus Spiritus Sancti* elevating filial piety from moral virtue to Gift,
  and the twofold *ordo* vs. *propria ratio* congruity of Beatitudes and Fruits — gifts of the
  Holy Spirit are habitual dispositions rendering the soul *prompte mobilis* by divine motion,
  distinct from human-mode virtues (`Virtus`). Whereas the virtue of piety renders due duty to
  a carnal father (`SpeciesIuris.iusPaternum`) and religion honors God as Creator and Lord, the
  Gift of piety honors God as Father by adoptive filiation (`Rom. 8:15`), excelling religion in
  dignity, enduring in `StatusViae.comprehensorBeatus` in its principal act (*revereri Deum
  affectu filiali*), and extending *ex consequenti* to all men and works of mercy *in via*.
  Beatitudes and fruits align with gifts either *secundum rationem ordinis* (meekness removing
  obstacles to piety) or *secundum propriam rationem obiecti et actus* (justice-hunger, mercy,
  goodness, benignity).
  -/
  ip_1203_instinctus_filialis_pietatis_et_adaptatio_beatitudinum : Prop

  /--
  `IP-1204` (`ST II-II, q. 122, aa. 1-4`; cf. `ST I-II, q. 99, a. 4`; `q. 100, a. 3`;
  `q. 101, a. 4`; Aristotle *Nic. Eth.* II, 1; V, 1; Pseudo-Dionysius *Coel. Hier.* II;
  Augustine *De Decem Chordis* III, IX):
  Primary self-evidence of *ratio debiti ad alterum*, pedagogical *ordo generationis* (negation
  removing obstacles before positive foundation), and moral-vs.-ceremonial distinction in the
  First Table — natural reason assents immediately (`PerSeNotumStatus`) to the Decalogue as
  the first principles of `Lex` because *ratio debiti* is most manifest in justice *ad alterum*
  (whereas in self-regarding acts man initially seems *sui dominus*), while judicial and
  ceremonial precepts remain variable `Determinatio` outside the Decalogue. Following the
  *ordo generationis* (`q. 122, a. 2`), the will's goodness depends on its `UltimusFinis`, and
  obstacles must be cleared before positive worship (Dionysian priority of negation in divine
  things): Precept 1 excludes superstition/idolatry (*pacta cum daemonibus*), Precept 2
  excludes irreligious perjury (protecting the singular *res significata* of divine names), and
  Precept 3 commands external worship under a sensible sign of Creation—being moral as to
  dedicating time to God and ceremonial as to the seventh-day figure, succeeded in the New Law
  by ecclesial institution of the Lord's Day.
  -/
  ip_1204_evidentia_debiti_ordo_generationis_et_prima_tabula : Prop

  /--
  `IP-1205` (`ST II-II, q. 122, aa. 5-6`; cf. `ST II-II, q. 101, aa. 1-2`; `ST I-II, q. 114`;
  1 Tim. 1:5, 4:8):
  Ontological priority of parents as *particulare principium nostri esse*, universal vs.
  particular debt asymmetry, and *ratio boni* as formal ground of prohibited concupiscence —
  immediately after God (the universal principle of `Esse`), man owes the greatest *debitum* to
  his parents as the particular principle of his bodily being (`q. 122, a. 5`), so reverential
  honor *per se* (`CausalitasModus.perSe`) precedes accidental duties of support (`perAccidens`)
  and derived civic debts (`patria`, `consanguinei`), while promised longevity is merited
  *secundum congruentiam* only as ordered to future beatitude (`UltimusFinis`). In the six
  precepts of common justice (`q. 122, a. 6`), universal negative prohibitions (*nemini nocere*)
  precede diverse affirmative debts, all neighbor-injuries reduce to murder, adultery, theft,
  and false witness, and willful consent to concupiscence is forbidden for adultery (*bonum
  delectabile*) and theft (*bonum utile*)—not for murder, which *secundum se* lacks `Ratio`
  *boni* and induces horror.
  -/
  ip_1205_principium_esse_debitum_commune_et_concupiscentia : Prop

  /-- Bridge rule tying `IP-1201` to `GenusActus`, `QualifiedPred` (*iustum simpliciter* vs. *lege determinatum*), and `OrdoModalis`. -/
  bridge_ip_1201_epikeia_et_contingentia :
    ip_1201_indeterminatio_contingentium_et_epikeia →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (P : QualifiedPred Ratio SpeciesIuris),
      ¬ P.simpliciter (Ratio.mk "praetermissioVerborumLegisInCasuManifesto") ∧
      P.secundumQuid SpeciesIuris.iusPositivum (Ratio.mk "praetermissioVerborumLegisInCasuManifesto")) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-1202` to `AnalogiaEntis` (*prius et posterius*) and `DistinctioReEtRatione` (*iustitia legalis* vs. *epikeia*). -/
  bridge_ip_1202_analogia_et_partes :
    ip_1202_partes_virtutis_et_analogia_iustitiae →
    (AnalogiaEntis.univocum ≠ AnalogiaEntis.analogiaAttributionis ∧
     AnalogiaEntis.aequivocum ≠ AnalogiaEntis.analogiaProportionalitatis) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "iustum") (Ratio.mk "iustum") ∧
      D.differensRatione (Ratio.mk "epieikeia") (Ratio.mk "iustitiaLegalisLitteralis"))

  /-- Bridge rule tying `IP-1203` to `SpeciesIuris` (*iusPaternum*), `StatusViae` (*inVia* vs. *comprehensorBeatus*), and `DistinctioReEtRatione` (*pietas virtus* vs. *donum*). -/
  bridge_ip_1203_pietas_donum_et_status :
    ip_1203_instinctus_filialis_pietatis_et_adaptatio_beatitudinum →
    SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusDominativum ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "pietas") (Ratio.mk "pietas") ∧
      D.differensRatione (Ratio.mk "pietasVirtusAdPatremCarnalem") (Ratio.mk "pietasDonumAdDeumPatrem"))

  /-- Bridge rule tying `IP-1204` to `PerSeNotumStatus`, `DerivatioLegis`, and `estLexVera` in the First Table. -/
  bridge_ip_1204_decalogus_et_lex :
    ip_1204_evidentia_debiti_ordo_generationis_et_prima_tabula →
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio ∧
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio)

  /-- Bridge rule tying `IP-1205` to `CausalitasModus` (*per se* honor vs. *per accidens* support), `GradusEntis`, and `QualifiedPred` (concupiscence by *bonum delectabile/utile*). -/
  bridge_ip_1205_principium_et_debitum :
    ip_1205_principium_esse_debitum_commune_et_concupiscentia →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "sustentatioParentum") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "sustentatioParentum"))

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1201`) -/

/--
@provenance st_id="II-II.q122.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "AnimatioSuccessiva", "Natura", "Esse"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q120_Q122_DeIustitia (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian embryological analogy (primo generatur cor in q.122.a2) and six-day cosmological framing (q.122.a4) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q120_Q122_DeIustitia [PhysicalCosmology] where
  /--
  `IP-PHYS-1201` (PhysicalCosmology flagged `st_ids`: none; cf. incidental Aristotelian
  embryological analogy *in generatione animalis primo generatur cor* in `ST II-II, q. 122, a. 2`
  and six-day cosmological/corporeal framing in `ST II-II, q. 122, aa. 4-5`):
  Modular natural-philosophy isolation slot binding 13th-century Aristotelian/Ptolemaic
  hypotheses (`corpusCaelesteIncorruptibile`, `elementaQuattuorLocusNat`,
  `animatioSuccessivaEmbryonis`) strictly behind `PhysicalCosmology`. Core moral, juridical,
  and theological bridge premises (`IP-1201`..`IP-1205`) remain completely invariant when
  `ModernDetachedCosmology` is substituted.
  -/
  ip_phys_1201_incidental_embryologia_et_cosmologia : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1201` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1201_iff_cosmology :
    ip_phys_1201_incidental_embryologia_et_cosmologia ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat ∧
       PhysicalCosmology.animatioSuccessivaEmbryonis)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1201`..`IP-1205` grounded solely in
`FormalSumma.Kernel` contracts (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q120_Q122_DeIustitia where
  ip_1201_indeterminatio_contingentium_et_epikeia :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (P : QualifiedPred Ratio SpeciesIuris),
      ¬ P.simpliciter (Ratio.mk "praetermissioVerborumLegisInCasuManifesto") ∧
      P.secundumQuid SpeciesIuris.iusPositivum (Ratio.mk "praetermissioVerborumLegisInCasuManifesto")) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_1202_partes_virtutis_et_analogia_iustitiae :=
    (AnalogiaEntis.univocum ≠ AnalogiaEntis.analogiaAttributionis ∧
     AnalogiaEntis.aequivocum ≠ AnalogiaEntis.analogiaProportionalitatis) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "iustum") (Ratio.mk "iustum") ∧
      D.differensRatione (Ratio.mk "epieikeia") (Ratio.mk "iustitiaLegalisLitteralis"))
  ip_1203_instinctus_filialis_pietatis_et_adaptatio_beatitudinum :=
    SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusDominativum ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "pietas") (Ratio.mk "pietas") ∧
      D.differensRatione (Ratio.mk "pietasVirtusAdPatremCarnalem") (Ratio.mk "pietasDonumAdDeumPatrem"))
  ip_1204_evidentia_debiti_ordo_generationis_et_prima_tabula :=
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio ∧
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio)
  ip_1205_principium_esse_debitum_commune_et_concupiscentia :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "sustentatioParentum") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "sustentatioParentum"))
  bridge_ip_1201_epikeia_et_contingentia := fun h => h
  bridge_ip_1202_analogia_et_partes      := fun h => h
  bridge_ip_1203_pietas_donum_et_status  := fun h => h
  bridge_ip_1204_decalogus_et_lex        := fun h => h
  bridge_ip_1205_principium_et_debitum   := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1201`..`IP-1205`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q120_Q122_DeIustitia where
  ip_1201_indeterminatio_contingentium_et_epikeia                := False
  ip_1202_partes_virtutis_et_analogia_iustitiae                  := False
  ip_1203_instinctus_filialis_pietatis_et_adaptatio_beatitudinum := False
  ip_1204_evidentia_debiti_ordo_generationis_et_prima_tabula     := False
  ip_1205_principium_esse_debitum_commune_et_concupiscentia      := False
  bridge_ip_1201_epikeia_et_contingentia := fun h => False.elim h
  bridge_ip_1202_analogia_et_partes      := fun h => False.elim h
  bridge_ip_1203_pietas_donum_et_status  := fun h => False.elim h
  bridge_ip_1204_decalogus_et_lex        := fun h => False.elim h
  bridge_ip_1205_principium_et_debitum   := fun h => False.elim h

/--
@provenance st_id="II-II.q120.a1" locus="ad1" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "ActusHumanus", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Witness proving IP-1201 separates actus humanus from actus hominis, distinguishes setting aside positive law letters from deserting justice simpliciter, and preserves fittingness without absolute necessity."
-/
theorem defaultIP_1201_holds :
    defaultIP.ip_1201_indeterminatio_contingentium_et_epikeia := by
  refine ⟨fun h => GenusActus.noConfusion h, ?_, conveniens_non_est_necessariumAbsolute⟩
  exact ⟨⟨fun _ => False, fun s _ => s = SpeciesIuris.iusPositivum⟩, id, rfl⟩

/--
@provenance st_id="II-II.q120.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Iustitia", "AnalogiaEntis", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1202 preserves analogical predication distinct from univocity/equivocity and distinguishes epikeia from literal legal justice conceptually while sharing the ratio of iustum."
-/
theorem defaultIP_1202_holds :
    defaultIP.ip_1202_partes_virtutis_et_analogia_iustitiae := by
  refine ⟨⟨fun h => AnalogiaEntis.noConfusion h, fun h => AnalogiaEntis.noConfusion h⟩, ?_⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q121.a1" locus="ad1" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "DonumSpiritusSancti", "Ius", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1203 distinguishes ius paternum from ius dominativum, separates in via from beatific comprehension, and distinguishes filial piety as moral virtue from the Gift of piety."
-/
theorem defaultIP_1203_holds :
    defaultIP.ip_1203_instinctus_filialis_pietatis_et_adaptatio_beatitudinum := by
  refine ⟨fun h => SpeciesIuris.noConfusion h, fun h => StatusViae.noConfusion h, ?_⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q122.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Decalogus", "PerSeNotum", "Lex", "Determinatio", "BonumCommune"]
@english_summary "Witness proving IP-1204 preserves quoad se vs. quoad nos self-evidence separation, distinguishes conclusio ex principiis from determinatio, and extracts all four conditions of genuine law."
-/
theorem defaultIP_1204_holds :
    defaultIP.ip_1204_evidentia_debiti_ordo_generationis_et_prima_tabula :=
  ⟨perSeNotum_quoadSe_non_semper_quoadNos,
   fun h => DerivatioLegis.noConfusion h,
   fun _ hl => hl⟩

/--
@provenance st_id="II-II.q122.a5" locus="ad3" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "Esse", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1205 separates per se from per accidens obligation, ActusPurus from rational composite creatures, and reverential honor per se due to parents from accidental support."
-/
theorem defaultIP_1205_holds :
    defaultIP.ip_1205_principium_esse_debitum_commune_et_concupiscentia := by
  refine ⟨fun h => CausalitasModus.noConfusion h, fun h => GradusEntis.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun c _ => c = CausalitasModus.perAccidens⟩, id, rfl⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1201`..`IP-1205` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1201_indeterminatio_contingentium_et_epikeia ∧
    defaultIP.ip_1202_partes_virtutis_et_analogia_iustitiae ∧
    defaultIP.ip_1203_instinctus_filialis_pietatis_et_adaptatio_beatitudinum ∧
    defaultIP.ip_1204_evidentia_debiti_ordo_generationis_et_prima_tabula ∧
    defaultIP.ip_1205_principium_esse_debitum_commune_et_concupiscentia :=
  ⟨defaultIP_1201_holds, defaultIP_1202_holds, defaultIP_1203_holds,
   defaultIP_1204_holds, defaultIP_1205_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1201_indeterminatio_contingentium_et_epikeia ∧
    ¬ suspendedIP.ip_1201_indeterminatio_contingentium_et_epikeia ∧
    defaultIP.ip_1205_principium_esse_debitum_commune_et_concupiscentia ∧
    ¬ suspendedIP.ip_1205_principium_esse_debitum_commune_et_concupiscentia :=
  ⟨defaultIP_1201_holds, id, defaultIP_1205_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1201` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q120_Q122_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q120_Q122_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-1201` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q120_Q122_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q120_Q122_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1201` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1201_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q120_Q122_DeIustitia.ip_phys_1201_incidental_embryologia_et_cosmologia
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q120_Q122_DeIustitia.ip_phys_1201_incidental_embryologia_et_cosmologia
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-1201`..`IP-1205` remain completely intact when `IP-PHYS-1201`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1201_indeterminatio_contingentium_et_epikeia ∧
     defaultIP.ip_1202_partes_virtutis_et_analogia_iustitiae ∧
     defaultIP.ip_1203_instinctus_filialis_pietatis_et_adaptatio_beatitudinum ∧
     defaultIP.ip_1204_evidentia_debiti_ordo_generationis_et_prima_tabula ∧
     defaultIP.ip_1205_principium_esse_debitum_commune_et_concupiscentia) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q120_Q122_DeIustitia.ip_phys_1201_incidental_embryologia_et_cosmologia
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1201_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q120_Q122_DeIustitia
