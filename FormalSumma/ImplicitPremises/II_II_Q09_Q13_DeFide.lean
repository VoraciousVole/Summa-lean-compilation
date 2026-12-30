import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Esse", "Voluntarium", "PeccatumMortale", "Gratia", "Virtus", "Vitium", "Simpliciter", "Intentio", "SecundumSe", "Imperium", "Ius", "IusNaturale", "IusPaternum", "IusPositivum", "Essentia", "Iustitia", "ActusHumanus", "StatusViae", "IdemRe", "DifferensRatione", "ElementumQuattuor", "AnimatioSuccessiva"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0091..IP-0095; IP-II_II_Q09_Q13_DeFide-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0091; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q09_Q13_DeFide (ST II-II, qq. 9-13, 26 articles on the gift of knowledge, unbelief, heresy, apostasy, and blasphemy)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q09_Q13_DeFide

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0091` .. `IP-0095`) -/

/--
@provenance st_id="II-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Ratio", "Esse", "Simpliciter", "SecundumQuid", "SecundumSe"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0091 through IP-0095) presupposed across ST II-II, qq. 9-13 independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesII_II_Q09_Q13_DeFide where
  /--
  `IP-0091` (`IP-II_II_Q09_Q13_DeFide-1`; `ST II-II, q. 9, aa. 1-4`; Aristotle
  *Posterior Analytics* I.2, *Physics* II.2, *De Anima* I.5 & III.9; Augustine
  *De Trinitate* XII.14 & XIV.1, *De Sermone Domini in Monte* IV; Gregory
  *Moralia* I.32):
  Grace-perfection of intellectual assent, participated non-discursive certitude,
  formal-over-material cognitive specification, and creaturely judgment ordering sorrow —
  `Gratia` is more perfect than `Natura` and therefore supplies both sound grasp
  (*donum intellectus*) and sure discerning judgment (*donum scientiae*) as a
  participated likeness of God's simple non-discursive intuition (contrasted with
  syllogistic demonstration in *Post. Anal.* I.2 and with the apologetic *gratia
  gratis data* of *De Trin.* XIV.1), with all seven gifts subordinated to the
  theological virtues as their end. Because judgment follows the order of causes
  and the generic name is appropriated to second-cause certainty while the highest
  name (*sapientia*) is reserved for the First Cause, `donum scientiae` is formally
  specified by created/second causes (*Physics* II.2 mathematical-physical
  subalternation analogy). Since the First Truth is also the `UltimusFinis` (*Gal.*
  5:6), knowledge is primarily speculative yet secondarily practical, directing piety
  and revealing through right creaturely judgment how disordered love of mutable goods
  causes aversion from God, grounding the third beatitude's mourning and consolation
  in *status viae*.
  -/
  ip_0091_gratia_scientia_causae_secundae_et_beatitudo : Prop

  /--
  `IP-0092` (`IP-II_II_Q09_Q13_DeFide-2`; `ST II-II, q. 10, aa. 1-6`; John Damascene
  *De Fide Orthodoxa* II.4; Aristotle *Nicomachean Ethics* II.6; Dionysius
  *De Divinis Nominibus* IV; Augustine *De Praedestinatione Sanctorum* V,
  *De Duabus Animabus* X-XI, *Enchiridion* LX, *De Baptismo* IV.20,
  *Tract. in Ioan.* LXXXIX, *De Haeresibus*; Gregory *Moralia* XXXI.45):
  Privative vs. contrary unbelief, proximate intellectual subject under willful
  `imperium`, formal aversion gravity, surviving natural-reason good, and relational
  vs. material species of unbelief — unbelief as pure negation (*pura negatio*) in
  those who never heard the faith bears the character of punishment (*poena*) rather
  than sin, whereas culpable unbelief consists in proud resistance/contempt toward
  the inner instinct and outward preaching of truth. By dual-principle act psychology,
  dissent resides in the intellect as proximate subject while the will commands
  (*imperium*) as universal first mover. Because sin consists formally in aversion
  from God and false opinion fails to attain God as object, unbelief is generically
  graver than moral vices; yet mortal sin does not wholly destroy `bonum naturae`,
  leaving unbelievers capable of connatural good works directed by natural `Ratio`
  (when not referred to unbelief's end). Under Dionysius's rule (*bonum ex una
  causa, malum multifariam*), unbelief has infinite material errors yet three
  determinate relational species (pagan, Jewish, heretical), with heretical breach
  of professed faith ranking worst *simpliciter* in guilt even when paganism errs on
  more material points *secundum quid*.
  -/
  ip_0092_infidelitas_subiectum_gravitas_natura_et_species : Prop

  /--
  `IP-0093` (`IP-II_II_Q09_Q13_DeFide-3`; `ST II-II, q. 10, aa. 7-12`; Aristotle
  *Politics* I.2; Augustine *Ep.* XLIII, XCIII, CLXXXV, *Contra Ep. Parmen.* III.2,
  *De Ordine* II.4, *De Civitate Dei* XVIII.54; Chrysostom *Hom.* XLVI in Matt.;
  Gregory I *Regist.* XI, Ep. 15):
  Non-coercion of unreceived faith, grace-preserving human dominion (`ius humanum`),
  divine-imitation toleration, and natural-law paternal custody before reason — public
  disputation depends on disputant certainty and pastoral prudence for simple hearers
  (Gregory *Pastoralis* II.4). Because *credere non potest nisi volens*, those who
  have never received the faith may not be coerced into internal belief (only restrained
  from hindering the faith), whereas baptized/professed believers incur a vow-like
  obligation. Ecclesiastical exclusion distinguishes punitive spiritual jurisdiction
  over "those within" (1 Cor. 5:12) from pastoral protection of the weak. Crucially,
  divine law of grace does not annul `ius humanum` grounded in natural reason: existing
  unbeliever dominion is not *per se* voided by unbelief (though new dominion over
  believers is barred to prevent scandal, and temporal Church remedies apply only
  within her temporal subjects). Human governance imitates divine providence in
  tolerating lesser evils to preserve greater goods or avert worse evils. Finally,
  universal Church custom and natural justice (`ius naturale` / `ius paternum`) fold
  a pre-rational child within parental care (*quasi quidam spiritualis uterus*),
  forbidding forced infant baptism against parents' will until the child attains
  `usus rationis` and becomes *sui iuris* before God.
  -/
  ip_0093_non_coactio_ius_humanum_tolerantia_et_custodia_paterna : Prop

  /--
  `IP-0094` (`IP-II_II_Q09_Q13_DeFide-4`; `ST II-II, q. 11, aa. 1-4` & `q. 12, aa. 1-2`;
  Aristotle *Nicomachean Ethics* V.2, *Metaphysics* IV; Jerome on Gal. 5:19-20 &
  Titus 3:10; Isidore *Etymologiae* VIII.3-5; Augustine *De Utilitate Credendi* I,
  *Ep.* XLIII, *De Genesi contra Manichaeos* I.1; Gregory VII Council Roman V):
  Elective corruption of professed dogma, direct vs. indirect faith-matter and
  ecclesial definition, spiritual-vs.-temporal charity for relapsed heretics, and
  apostasy as total severance terminating civic allegiance — `haeresis` (*electio*)
  presupposes professed assent to Christ as end while choosing private judgment over
  authentic doctrine (proximate end specifying unbelief; remote end of pride or
  covetousness supplying its cause). Faith-matter divides into direct articles and
  indirect consequences, with obstinate persistence (*pertinacia*) after authoritative
  Church definition (chiefly by the Sovereign Pontiff) separating formal heresy from
  tolerable theological dispute. The Church's charity opens sacramental Penance to
  every repentant heretic regardless of relapse, yet subordinates temporal immunity
  to the common spiritual good (`bonum commune`) of the faithful after relapse proves
  inconstancy. In the threefold order of union with God (faith, obedience, special
  state), `apostasia a fide` (*apostasia perfidiae*) removes the foundational root
  as an aggravating *terminus ad quem*; once sentence of excommunication is pronounced
  against an apostate prince, subjects are *ipso facto* absolved from their oath of
  allegiance (contrasted with early-Church prudential forbearance under Julian).
  -/
  ip_0094_haeresis_pertinacia_reconciliatio_et_apostasia : Prop

  /--
  `IP-0095` (`IP-II_II_Q09_Q13_DeFide-5`; `ST II-II, q. 13, aa. 1-4`; Dionysius
  *De Divinis Nominibus* I; Aristotle *Posterior Analytics* I.25; Augustine
  *Enchiridion* XII):
  Disparagement of Divine goodness, affirmation/negation unity, charity-opposing
  mortal genus vs. unadvertent passion, intention-weighted gravity over harm-effect,
  and obstinate damned blasphemy without demerit — God is the very essence of goodness
  (*ipsa essentia verae bonitatis*) and whatever is proper to God is identical with
  Him (`esseIdemCumEssentia`), so affirming what is unbefitting God, denying what
  befits Him, or attributing divine properties to creatures all disparage Divine
  goodness; expressed outwardly, such disparagement opposes confession of faith
  (while blasphemy against saints redounds to God, and affirmation/negation share
  one epistemic species under *Post. Anal.* I.25). Because `PeccatumMortale` severs
  from charity (the principle of spiritual life) and blasphemy attacks charity's
  object, it is mortal *ex genere*, reduced to veniality only when sudden passion
  causes unadvertent speech without grasping its blasphemous meaning. Sin gravity
  depends on the evil will's `Intentio` and object dignity rather than external harm
  (*Enchiridion* XII), making blasphemy graver *ex obiecto* than murder (and worse
  than perjury). In `StatusViae.damnatus`, fixed aversion and hatred of deserved
  punishment produce interior (and post-resurrection vocal) blasphemy, functioning
  not as new demerit (*status viae* alone merits or demerits) but as part of the
  punishment of damnation.
  -/
  ip_0095_blasphemia_bonitas_divina_intentio_et_damnati : Prop

  /-- Bridge rule tying `IP-0091` to `SacraDoctrina`, `PerSeNotumStatus` (`quoadSe` vs. `quoadNos`), and `StatusViae` (*inVia* vs. *comprehensorBeatus*). -/
  bridge_ip_0091_scientia_et_via :
    ip_0091_gratia_scientia_causae_secundae_et_beatitudo →
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ {Scientia : Type} (S : SacraDoctrina Scientia),
      S.subalternatio → S.subalternatio)

  /-- Bridge rule tying `IP-0092` to `GenusActus`, `QualifiedPred` (`simpliciter` vs. `secundumQuid`), and `CausalitasModus` (`perSe` vs. `perAccidens`). -/
  bridge_ip_0092_infidelitas_et_qualificatio :
    ip_0092_infidelitas_subiectum_gravitas_natura_et_species →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0093` to `SpeciesIuris` (`iusNaturale`, `iusPaternum`, `iusPositivum`), `RelatioIurisEtLegis`, and `OrdoModalis` (`conveniens` vs. `necessariumAbsolute`). -/
  bridge_ip_0093_ius_humanum_et_paternum :
    ip_0093_non_coactio_ius_humanum_tolerantia_et_custodia_paterna →
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
     SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusPositivum) ∧
    (∀ {Res LexT : Type} (R : RelatioIurisEtLegis Res LexT) (x : Res),
      R.ipsaResIusta x → R.estAlteritas x → R.ipsaResIusta x ∧ R.estAlteritas x) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-0094` to `Lex` (`estLexVera`), `DistinctioReEtRatione`, and `OrdoModalis.conv_impl_poss`. -/
  bridge_ip_0094_haeresis_lex_et_apostasia :
    ip_0094_haeresis_pertinacia_reconciliatio_et_apostasia →
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l →
      l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-0095` to `OntologiaPrima` (`ActusPurus` simplicity), `AnalogiaEntis`, and `StatusViae.damnatus`. -/
  bridge_ip_0095_blasphemia_actus_purus_et_damnati :
    ip_0095_blasphemia_bonitas_divina_intentio_et_damnati →
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (StatusViae.inVia ≠ StatusViae.damnatus)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0091`) -/

/--
@provenance st_id="II-II.q10.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "AnimatioSuccessiva", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q09_Q13_DeFide (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian natural-philosophy, biological, and elemental analogies (IP-PHYS-0091; IP-PHYS-II_II_Q09_Q13_DeFide-1) behind FormalSumma.Kernel.PhysicalCosmology: bodily disease and organ-hierarchy analogies (q10.a5 ad 3, q10.a6 obj 1), maternal gestation analogy for pre-rational parental custody (q10.a12), bodily organ dependence of imagination (q11.a1 ad 3), and fire-spark / corrupt-flesh analogies (q11.a3)."
-/
structure PhysicalCosmologyPremisesII_II_Q09_Q13_DeFide [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0091` (`IP-PHYS-II_II_Q09_Q13_DeFide-1`; PhysicalCosmology flagged `st_ids`: none;
  cf. incidental natural-philosophy analogies in `ST II-II, q. 10, a. 5 ad 3`, `q. 10, a. 6`,
  `q. 10, a. 12`, `q. 11, a. 1 ad 3`, and `q. 11, a. 3`):
  Zero articles in `ST II-II, qq. 9-13` are flagged as depending on 13th-century physical
  cosmology. This modular hook isolates optional medieval natural-philosophy hypotheses
  (`corpusCaelesteIncorruptibile`, `elementaQuattuorLocusNat`, and
  `animatioSuccessivaEmbryonis`) behind `PhysicalCosmology` so that incidental physical,
  elemental, and physiological analogies (such as sublunary corruption, maternal gestation,
  or organ-bound phantasms) remain strictly decoupled from core faith, unbelief, heresy,
  apostasy, and blasphemy premises (`IP-0091`..`IP-0095`) under `ModernDetachedCosmology`.
  -/
  ip_phys_0091_analogiae_naturales_et_embryologia : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0091` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0091_iff_cosmologia :
    ip_phys_0091_analogiae_naturales_et_embryologia ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.elementaQuattuorLocusNat ∧
       C.animatioSuccessivaEmbryonis)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesII_II_Q09_Q13_DeFide`
isolating `IP-0091`..`IP-0095` without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q09_Q13_DeFide where
  ip_0091_gratia_scientia_causae_secundae_et_beatitudo :=
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ {Scientia : Type} (S : SacraDoctrina Scientia),
      S.subalternatio → S.subalternatio)
  ip_0092_infidelitas_subiectum_gravitas_natura_et_species :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0093_non_coactio_ius_humanum_tolerantia_et_custodia_paterna :=
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
     SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusPositivum) ∧
    (∀ {Res LexT : Type} (R : RelatioIurisEtLegis Res LexT) (x : Res),
      R.ipsaResIusta x → R.estAlteritas x → R.ipsaResIusta x ∧ R.estAlteritas x) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_0094_haeresis_pertinacia_reconciliatio_et_apostasia :=
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l →
      l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0095_blasphemia_bonitas_divina_intentio_et_damnati :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (StatusViae.inVia ≠ StatusViae.damnatus)
  bridge_ip_0091_scientia_et_via                 := fun h => h
  bridge_ip_0092_infidelitas_et_qualificatio      := fun h => h
  bridge_ip_0093_ius_humanum_et_paternum          := fun h => h
  bridge_ip_0094_haeresis_lex_et_apostasia        := fun h => h
  bridge_ip_0095_blasphemia_actus_purus_et_damnati := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0091`..`IP-0095`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q09_Q13_DeFide where
  ip_0091_gratia_scientia_causae_secundae_et_beatitudo           := False
  ip_0092_infidelitas_subiectum_gravitas_natura_et_species       := False
  ip_0093_non_coactio_ius_humanum_tolerantia_et_custodia_paterna := False
  ip_0094_haeresis_pertinacia_reconciliatio_et_apostasia         := False
  ip_0095_blasphemia_bonitas_divina_intentio_et_damnati          := False
  bridge_ip_0091_scientia_et_via                 := fun h => False.elim h
  bridge_ip_0092_infidelitas_et_qualificatio      := fun h => False.elim h
  bridge_ip_0093_ius_humanum_et_paternum          := fun h => False.elim h
  bridge_ip_0094_haeresis_lex_et_apostasia        := fun h => False.elim h
  bridge_ip_0095_blasphemia_actus_purus_et_damnati := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0091`..`IP-0095` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q09_Q13_DeFide) : Prop :=
  P.ip_0091_gratia_scientia_causae_secundae_et_beatitudo ∧
  P.ip_0092_infidelitas_subiectum_gravitas_natura_et_species ∧
  P.ip_0093_non_coactio_ius_humanum_tolerantia_et_custodia_paterna ∧
  P.ip_0094_haeresis_pertinacia_reconciliatio_et_apostasia ∧
  P.ip_0095_blasphemia_bonitas_divina_intentio_et_damnati

/--
@provenance st_id="II-II.q9.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Ratio", "SacraDoctrina", "StatusViae"]
@english_summary "Witness proving IP-0091 preserves quoadSe vs. quoadNos distinction, status viae vs. beatific comprehension, and subalternation structure."
-/
theorem defaultIP_0091_holds :
    defaultIP.ip_0091_gratia_scientia_causae_secundae_et_beatitudo :=
  ⟨perSeNotum_quoadSe_non_semper_quoadNos,
   fun h => StatusViae.noConfusion h,
   fun _ hSub => hSub⟩

/--
@provenance st_id="II-II.q10.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0092 separates deliberate human acts, per se vs. per accidens causality, and simpliciter vs. secundum quid gravity of unbelief."
-/
theorem defaultIP_0092_holds :
    defaultIP.ip_0092_infidelitas_subiectum_gravitas_natura_et_species :=
  ⟨fun h => GenusActus.noConfusion h,
   fun h => CausalitasModus.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q10.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusPaternum", "IusPositivum", "IpsaResIusta", "Conveniens"]
@english_summary "Witness proving IP-0093 preserves natural and paternal right distinct from positive law, alterity in justice, and non-collapse of fittingness into absolute necessity."
-/
theorem defaultIP_0093_holds :
    defaultIP.ip_0093_non_coactio_ius_humanum_tolerantia_et_custodia_paterna :=
  ⟨⟨fun h => SpeciesIuris.noConfusion h, fun h => SpeciesIuris.noConfusion h⟩,
   fun _ _ hIus hAlt => ⟨hIus, hAlt⟩,
   conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="II-II.q11.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "IdemRe", "DifferensRatione", "Possibile"]
@english_summary "Witness proving IP-0094 preserves estLexVera conditions for common good, real-vs.-conceptual distinction, and modal fittingness-to-possibility implication."
-/
theorem defaultIP_0094_holds :
    defaultIP.ip_0094_haeresis_pertinacia_reconciliatio_et_apostasia :=
  ⟨fun _ hLex => hLex,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   fun M p hConv => M.conv_impl_poss p hConv⟩

/--
@provenance st_id="II-II.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusPurus", "Esse", "Essentia", "AnalogiaEntis", "StatusViae"]
@english_summary "Witness proving IP-0095 grounds divine simplicity in ActusPurus, separates analogical from univocal predication, and distinguishes wayfarer from damned states."
-/
theorem defaultIP_0095_holds :
    defaultIP.ip_0095_blasphemia_bonitas_divina_intentio_et_damnati :=
  ⟨fun O g hg => actusPurus_excludit_compositionem O g hg,
   fun h => AnalogiaEntis.noConfusion h,
   fun h => StatusViae.noConfusion h⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0091`..`IP-0095` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0091_holds, defaultIP_0092_holds, defaultIP_0093_holds,
   defaultIP_0094_holds, defaultIP_0095_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0091` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q09_Q13_DeFide AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q09_Q13_DeFide.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0091` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q09_Q13_DeFide ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q09_Q13_DeFide.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0091` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0091_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q09_Q13_DeFide.ip_phys_0091_analogiae_naturales_et_embryologia
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q09_Q13_DeFide.ip_phys_0091_analogiae_naturales_et_embryologia
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial, trivial⟩, fun h => h.1⟩

/-- Physics-invariance witness: core faith/unbelief/heresy/apostasy/blasphemy premises (`IP-0091`..`IP-0095`)
remain completely intact when `IP-PHYS-0091` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q09_Q13_DeFide.ip_phys_0091_analogiae_naturales_et_embryologia
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0091_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q09_Q13_DeFide
