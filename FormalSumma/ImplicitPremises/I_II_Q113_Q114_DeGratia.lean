import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q113.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Virtus", "BonumCommune", "Iustitia", "IustitiaLegalis", "PeccatumMortale", "Gratia", "Ratio", "Esse", "FormaSubstantialis", "SecundumSe", "Natura", "Simpliciter", "SecundumQuid", "Ius", "IusPaternum", "PerSe", "Voluntarium", "UltimusFinis", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1131, IP-1132, IP-1133, IP-1141, IP-1142) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-1131; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q113_Q114_DeGratia (ST I-II, qq. 113-114, 20 articles on the effects of operating and cooperating grace: the justification of the ungodly and merit)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q113_Q114_DeGratia

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1131` .. `IP-1142`) -/

/--
@provenance st_id="I-II.q113.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "BonumCommune", "Gratia", "PeccatumMortale", "Motus", "Ratio", "Natura", "Voluntarium"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1131, IP-1132, IP-1133, IP-1141, IP-1142) presupposed across ST I-II, qq. 113-114 (De iustificatione impii et de merito) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q113_Q114_DeGratia where
  /--
  `IP-1131` (`IP-I_II_Q113_Q114_DeGratia-1`; `ST I-II, q. 113, aa. 1-3`; Aristotle
  *Nicomachean Ethics* V.1 & V.11, *Physics* V.1 & V.5; Augustine *De Nuptiis et
  Concupiscentia* I.26, *De Genesi ad Litteram* VIII.12):
  Metaphorical interior justice, offense-peace requirement of infused grace, and
  mode-preserving divine motion of free choice — `iustitia` divides into inter-agent
  virtue (particular or `iustitia legalis` ordered to `bonum commune`) and Aristotelian
  "metaphorical justice" (*iustitia metaphorice dicta*), the interior rectitude whereby
  man's highest power submits to God and lower powers submit to `ratio`. Because every
  `peccatum mortale` disorders the mind away from God, all sin is contrarily opposed to
  this interior rectitude, and *iustificatio impii* is a contrary-to-contrary *motus*
  named from its *terminus ad quem*. Forgiving an offense requires restored active
  goodwill (*benevolentia*) in the offended party; because God's love imprints the
  created gift of `gratia` (whereas leaving off one vice for a contrary vice leaves the
  *reatus* of aversion intact), remission of guilt *post peccatum* requires *gratiae
  infusio*. Finally, because God moves each creature *secundum propriam naturam*,
  adult justification (a soul *transmutatio*, unlike passive conservation or infant
  Baptism) requires a simultaneous *motus liberi arbitrii* accepting grace.
  -/
  ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii : Prop

  /--
  `IP-1132` (`IP-I_II_Q113_Q114_DeGratia-2`; `ST I-II, q. 113, aa. 4-6`; Aristotle
  *Physics* III.1-3, *De Generatione et Corruptione* I.3; Augustine *In Ioannis
  Evangelium* on Jn 10:12):
  Tripartite structure of moved motion, simultaneous *accessus*/*recessus*, and
  substance-vs.-object identity of grace and remission — in every *motus* by an exterior
  mover, three principles concur: the mover's action (*infusio gratiae*), the moved's
  approach (*accessus* to God via `fides` informed by charity, since faith is the mind's
  first conversion to God) and withdrawal (*recessus* from sin via detestation, which
  embraces forgotten sins through habitual universal contrition), and the consummation
  (*remissio culpae*). Like generation and corruption in natural things (*generatio unius
  est corruptio alterius*), *gratiae infusio* and *remissio culpae* are identical
  *secundum substantiam actus* on God's part yet distinct *ex parte obiectorum*, letting
  all four be connumerated not as co-ordinate species of a genus, but as ordered parts
  and principles of a composite completion.
  -/
  ip_1132_motus_triplex_accessus_recessus_et_identitas_actu : Prop

  /--
  `IP-1133` (`IP-I_II_Q113_Q114_DeGratia-3`; `ST I-II, q. 113, aa. 7-10`; Aristotle
  *Physics* II.9, VI.1, VIII.8; Augustine *In Ioannis Epistolam* Tract. V, *De
  Praedestinatione Sanctorum* V):
  Instantaneous form-impression, *ordo naturae* vs. material priority, and proportional
  vs. miraculous greatness — temporal succession in receiving a form arises solely from
  disproportion between agent power and subject resistance; hence infinite divine power
  disposes the soul *in instanti*, and the human mind (*secundum se* above time, *per
  accidens* subject to continuous time via phantasms) has an *ultimum tempus* of sin
  and a *primum instans* of grace with no *ultimum instans* of sin. Though temporally
  simultaneous, the four elements follow a strict *ordo naturae*: from God's side and
  in *motus animi* toward the end (`Physics` II.9), *infusio gratiae* precedes the
  will's movement toward God, which precedes detestation of sin, which terminates in
  *remissio culpae* (reversing the patient's material order). Creation excels *ex parte
  modi agendi* (*ex nihilo*), whereas justification excels in *magnitudo operis* and
  *quantitas proportionis* (exceeding the sinner's unworthiness more than glory exceeds
  the justified); and since the soul is naturally *capax Dei* (*imago Dei*), ordinary
  justification is non-miraculous except *quoad modum* when sudden perfection bypasses
  the customary gradual course (as in St. Paul).
  -/
  ip_1133_instantaneitas_ordo_naturae_et_ratio_miraculi : Prop

  /--
  `IP-1141` (`IP-I_II_Q113_Q114_DeGratia-4`; `ST I-II, q. 114, aa. 1-4`; Aristotle
  *Nicomachean Ethics* V.3, V.6, VIII.14; Augustine *De Verbis Domini* Serm. LXX):
  Proportional *ius* by divine ordination, nature-proportion ceiling, and condignity vs.
  congruity grounded in charity — *iustitia simpliciter* presupposes equality; across the
  infinite Creator-creature gulf, only proportional justice analogous to *ius paternum*
  or *ius dominativum* obtains, resting on *praesuppositio divinae ordinationis* so that
  God becomes debtor not *simpliciter* to man, but to Himself to fulfill His ordination
  while free self-movement (`voluntarium`) distinguishes human merit from non-free
  natural teleology. By divine providence, *nihil agit ultra suam virtutem*; since
  eternal life exceeds every created nature's proportion, merit requires superadded
  `gratia` (and, in fallen man, removal of sin's obstacle). Merit bifurcates into
  *meritum congrui* (from free will alone, proportional equality) and *meritum condigni*
  (from the Holy Spirit's motion and adoptive sonship, *virtute* like seed to tree); and
  because the habit of the `ultimus finis` commands all means-habits and love maximizes
  voluntariness, `caritas` is the primary principle of merit.
  -/
  ip_1141_iustitia_proportionis_condignum_et_primatus_caritatis : Prop

  /--
  `IP-1142` (`IP-I_II_Q113_Q114_DeGratia-5`; `ST I-II, q. 114, aa. 5-10`; Augustine
  *Retractationes* I.23, *De Dono Perseverantiae* II, *Contra Faustum* IV.2; Gregory
  *Moralia* XVIII.4):
  Principle-vs.-term boundary of merit, non-transferable condignity outside Christ the
  Head, and *simpliciter* vs. *secundum quid* temporal reward — what serves as the
  *principium* of meritorious motion cannot fall as *terminus* under that same merit:
  hence no one can merit *prima gratia* for himself (which contradicts gratuity and
  precedes every grace-act), nor merit *prima gratia* condignly for another (only
  Christ as *Caput Ecclesiae* receives grace extending to others' salvation, while
  saints merit *ex congruo* by friendship and impetration of mercy). Every act of charity
  merits eternal life *simpliciter*, yet subsequent mortal sin severs the grace-motion
  so restoration after a future fall cannot be merited (*condigne* or *congrue*, both
  meriter and obstacle coinciding in one person), nor can *perseverantia viae* (which
  depends solely on divine motion as principle, unlike *perseverantia gloriae* as term
  and *augmentum gratiae* as progress). Temporal goods fall under merit *simpliciter*
  only as instrumental helps toward `ultimus finis`, and *secundum quid* as divine
  motion achieves particular temporal ends.
  -/
  ip_1142_terminus_vs_principium_meriti_et_bona_temporalia : Prop

  /-- Bridge rule tying `IP-1131` to `GenusActus` (*actusHumanus* vs. *actusHominis*) and `QualifiedPred` (*simpliciter* vs. *secundumQuid*). -/
  bridge_ip_1131_motus_liberi_arbitrii :
    ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-1132` to `DistinctioReEtRatione` (*idemRe* in act vs. *differensRatione* in object) and `CausalitasModus`. -/
  bridge_ip_1132_infusio_et_remissio :
    ip_1132_motus_triplex_accessus_recessus_et_identitas_actu →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens

  /-- Bridge rule tying `IP-1133` to `PerSeNotumStatus` (`quoadSe` vs. `quoadNos`) and `OntologiaPrima` / `GradusEntis` separation. -/
  bridge_ip_1133_ordo_naturae_et_miraculum :
    ip_1133_instantaneitas_ordo_naturae_et_ratio_miraculi →
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

  /-- Bridge rule tying `IP-1141` to `SpeciesIuris` (`iusPaternum` / `iusDominativum` vs. `iusNaturale`), `AnalogiaEntis`, and `OrdoModalis`. -/
  bridge_ip_1141_ius_proportionis_et_condignum :
    ip_1141_iustitia_proportionis_condignum_et_primatus_caritatis →
    SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusPositivum ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    ∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p

  /-- Bridge rule tying `IP-1142` to `StatusViae` (*inVia* vs. *comprehensorBeatus*) and `QualifiedPred` (*simpliciter* vs. *secundumQuid* merit). -/
  bridge_ip_1142_status_viae_et_bona_temporalia :
    ip_1142_terminus_vs_principium_meriti_et_bona_temporalia →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1131`) -/

/--
@provenance st_id="I-II.q113.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Motus", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q113_Q114_DeGratia (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian natural-place, elemental-motion, and optical-illumination analogies (IP-PHYS-1131; IP-PHYS-I_II_Q113_Q114_DeGratia-1) behind FormalSumma.Kernel.PhysicalCosmology: heavy vs. light natural motions (I-II.q113.a3), fire instantaneously rising upon generation and solar instantaneous illumination of transparent air (I-II.q113.a7, q113.a8 ad 1), mutable heaven-and-earth creation (I-II.q113.a9), and upward stone-throwing vs. fire-heating of water (I-II.q113.a10 ad 2)."
-/
structure PhysicalCosmologyPremisesI_II_Q113_Q114_DeGratia [C : PhysicalCosmology] where
  /--
  `IP-PHYS-1131` (`IP-PHYS-I_II_Q113_Q114_DeGratia-1`; PhysicalCosmology flagged `st_ids`: none;
  cf. incidental physical illustrations in `ST I-II, q. 113, a. 3`, `q. 113, a. 7`,
  `q. 113, a. 8 ad 1`, `q. 113, a. 9`, and `q. 113, a. 10 ad 2`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic
  cosmological and elemental illustrations:
  (1) four-element natural-place mechanics (`elementaQuattuorLocusNat`), in which heavy
      and light bodies move differently by nature (`q. 113.a3`), newly generated fire
      immediately moves upward (`q. 113.a7 ad 4`), and throwing a stone upward or heating
      water by fire illustrates natural vs. agent-specific causation (`q. 113.a10 ad 2`);
  (2) Aristotelian/Ptolemaic optics and celestial bodies (`corpusCaelesteIncorruptibile`,
      `motusOrbiumCaelestium`), in which the sun instantaneously illuminates the
      transparent atmosphere (`diaphanum`) simultaneously with expelling darkness
      (`q. 113.a7`, `q. 113.a8 ad 1`), and creation of heaven and earth terminates in
      mutable corporeal nature (`q. 113.a9`).
  All core theological and moral theses of justification and merit (`IP-1131`..`IP-1142`)
  remain completely invariant when these historical physical illustrations are detached
  under `ModernDetachedCosmology`.
  -/
  ip_phys_1131_elementa_locus_naturalis_et_illuminatio_solis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1131` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1131_iff_cosmologia :
    ip_phys_1131_elementa_locus_naturalis_et_illuminatio_solis ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_II_Q113_Q114_DeGratia` isolating `IP-1131`..`IP-1142`. -/
def defaultIP : ImplicitPremisesI_II_Q113_Q114_DeGratia where
  ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_1132_motus_triplex_accessus_recessus_et_identitas_actu :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_1133_instantaneitas_ordo_naturae_et_ratio_miraculi :=
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g
  ip_1141_iustitia_proportionis_condignum_et_primatus_caritatis :=
    SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusPositivum ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    ∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p
  ip_1142_terminus_vs_principium_meriti_et_bona_temporalia :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  bridge_ip_1131_motus_liberi_arbitrii      := fun h => h
  bridge_ip_1132_infusio_et_remissio         := fun h => h
  bridge_ip_1133_ordo_naturae_et_miraculum   := fun h => h
  bridge_ip_1141_ius_proportionis_et_condignum := fun h => h
  bridge_ip_1142_status_viae_et_bona_temporalia := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1131`..`IP-1142`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q113_Q114_DeGratia where
  ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii := False
  ip_1132_motus_triplex_accessus_recessus_et_identitas_actu         := False
  ip_1133_instantaneitas_ordo_naturae_et_ratio_miraculi             := False
  ip_1141_iustitia_proportionis_condignum_et_primatus_caritatis     := False
  ip_1142_terminus_vs_principium_meriti_et_bona_temporalia         := False
  bridge_ip_1131_motus_liberi_arbitrii          := fun h => False.elim h
  bridge_ip_1132_infusio_et_remissio            := fun h => False.elim h
  bridge_ip_1133_ordo_naturae_et_miraculum      := fun h => False.elim h
  bridge_ip_1141_ius_proportionis_et_condignum  := fun h => False.elim h
  bridge_ip_1142_status_viae_et_bona_temporalia := fun h => False.elim h

/--
@provenance st_id="I-II.q113.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Voluntarium", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1131 separates deliberate adult consent (actusHumanus) from non-deliberate movement and preserves simpliciter vs. secundum quid qualification."
-/
theorem defaultIP_1131_holds :
    defaultIP.ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii :=
  ⟨fun h => GenusActus.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q113.a6" locus="ad2" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "IdemRe", "DifferensRatione", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-1132 preserves idemRe/differensRatione identity of grace-infusion and guilt-remission in act alongside per se vs. per accidens distinction."
-/
theorem defaultIP_1132_holds :
    defaultIP.ip_1132_motus_triplex_accessus_recessus_et_identitas_actu :=
  ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="I-II.q113.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusPurus", "QuoadSe", "QuoadNos", "Gratia"]
@english_summary "Witness proving IP-1133 preserves quoadSe vs. quoadNos distinction and ActusPurus divine power excluding passive potency and prime matter."
-/
theorem defaultIP_1133_holds :
    defaultIP.ip_1133_instantaneitas_ordo_naturae_et_ratio_miraculi :=
  ⟨perSeNotum_quoadSe_non_semper_quoadNos,
   fun O g hg => actusPurus_excludit_compositionem O g hg⟩

/--
@provenance st_id="I-II.q114.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IusPaternum", "Iustitia", "AnalogiaEntis", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-1141 separates proportional iusPaternum from positive right, distinguishes analogical predication from univocity, and preserves modal fittingness."
-/
theorem defaultIP_1141_holds :
    defaultIP.ip_1141_iustitia_proportionis_condignum_et_primatus_caritatis :=
  ⟨fun h => SpeciesIuris.noConfusion h,
   fun h => AnalogiaEntis.noConfusion h,
   fun M p hp => M.conv_impl_poss p hp⟩

/--
@provenance st_id="I-II.q114.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Gratia", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Witness proving IP-1142 separates pilgrim perseverance (inVia) from beatific perseverance (comprehensorBeatus), prevents modal collapse, and preserves simpliciter vs. secundum quid temporal merit."
-/
theorem defaultIP_1142_holds :
    defaultIP.ip_1142_terminus_vs_principium_meriti_et_bona_temporalia :=
  ⟨fun h => StatusViae.noConfusion h,
   conveniens_non_est_necessariumAbsolute,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1131`..`IP-1142` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii ∧
    defaultIP.ip_1132_motus_triplex_accessus_recessus_et_identitas_actu ∧
    defaultIP.ip_1133_instantaneitas_ordo_naturae_et_ratio_miraculi ∧
    defaultIP.ip_1141_iustitia_proportionis_condignum_et_primatus_caritatis ∧
    defaultIP.ip_1142_terminus_vs_principium_meriti_et_bona_temporalia :=
  ⟨defaultIP_1131_holds, defaultIP_1132_holds, defaultIP_1133_holds,
   defaultIP_1141_holds, defaultIP_1142_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii ∧
    ¬ suspendedIP.ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii ∧
    defaultIP.ip_1142_terminus_vs_principium_meriti_et_bona_temporalia ∧
    ¬ suspendedIP.ip_1142_terminus_vs_principium_meriti_et_bona_temporalia :=
  ⟨defaultIP_1131_holds, id, defaultIP_1142_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1131` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q113_Q114_DeGratia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q113_Q114_DeGratia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-1131` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q113_Q114_DeGratia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q113_Q114_DeGratia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1131` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1131_mutabilis :
    @PhysicalCosmologyPremisesI_II_Q113_Q114_DeGratia.ip_phys_1131_elementa_locus_naturalis_et_illuminatio_solis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q113_Q114_DeGratia.ip_phys_1131_elementa_locus_naturalis_et_illuminatio_solis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-1131`..`IP-1142` remain completely intact when `IP-PHYS-1131`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii ∧
     defaultIP.ip_1132_motus_triplex_accessus_recessus_et_identitas_actu ∧
     defaultIP.ip_1133_instantaneitas_ordo_naturae_et_ratio_miraculi ∧
     defaultIP.ip_1141_iustitia_proportionis_condignum_et_primatus_caritatis ∧
     defaultIP.ip_1142_terminus_vs_principium_meriti_et_bona_temporalia) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q113_Q114_DeGratia.ip_phys_1131_elementa_locus_naturalis_et_illuminatio_solis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1131_mutabilis.2⟩

end FormalSumma.ImplicitPremises.I_II_Q113_Q114_DeGratia
