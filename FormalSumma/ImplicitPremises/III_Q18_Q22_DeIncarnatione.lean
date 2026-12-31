import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q18.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Suppositum", "Hypostasis", "Persona", "Ratio", "Electio", "Virtus", "Gratia", "Sacramentum", "Simpliciter", "SecundumQuid", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0181..IP-0185) and a modular PhysicalCosmology hook (IP-PHYS-0181; PhysicalCosmology flagged st_ids: none) for III_Q18_Q22_DeIncarnatione (ST III, qq. 18-22, 22 articles)."
-/

namespace FormalSumma.ImplicitPremises.III_Q18_Q22_DeIncarnatione

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0181` .. `IP-0185`) -/

/--
@provenance st_id="III.q18.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Suppositum", "Hypostasis", "Persona", "Ratio", "Electio", "Virtus", "Gratia", "Sacramentum", "Simpliciter", "SecundumQuid"]
@english_summary "Record isolating the five unstated Christological, metaphysical, and Patristic bridge premises (IP-0181 through IP-0185) presupposed across ST III, qq. 18-22 (Christ's two wills, operations and merit, subjection to the Father, prayer, and priesthood) without embedding them silently in Adjudicated theorem statements."
-/
structure ImplicitPremisesIII_Q18_Q22_DeIncarnatione where
  /--
  `IP-0181` (`ST III, q. 18, a. 1-2` & `q. 19, a. 1-2`; John Damascene *De Fide Orthodoxa* III.14-15;
  Council of Constantinople III; Aristotle *De Anima* II.1):
  *Voluntas et operatio sequuntur naturam; actiones autem sunt suppositorum* — Every complete
  intellectual nature retains its own intrinsic principle of willing (`voluntas`) and proper
  operation (`operatio`), while actions belong to the subsisting `Suppositum` (`hypostasis`)
  using the assumed human nature as an animated, rational *instrumentum coniunctum divinitatis*
  without collapsing the two wills or two operations into one.
  -/
  IP_0181_voluntas_et_operatio_sequuntur_naturam : Prop

  /--
  `IP-0182` (`ST III, q. 18, a. 3-6` & `q. 21, a. 4`; John Damascene *De Fide Orthodoxa* II.22, III.14;
  Aristotle *Nicomachean Ethics* III.2, *Categories* 10):
  Distinction between *voluntas ut natura* (*thelesis*, simple inclination toward a natural good)
  and *voluntas ut ratio* (*boulesis*, deliberative choice/`electio` of means ordered to the end),
  paired with Aristotle's condition for contrariety (*opposition in eodem et secundum idem*). Hence
  natural shrinking of sensuality or *voluntas ut natura* from suffering creates no contrariety of
  wills when subordinated to *voluntas ut ratio* and the divine will.
  -/
  IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio : Prop

  /--
  `IP-0183` (`ST III, q. 19, a. 3-4`; Aristotle *Nicomachean Ethics* I.8):
  Merit and headship bridge (*nemo meretur quod iam perfecte possidet* & *gratia capitis*):
  Meritorious action requires a *status viae* with respect to a perfection not yet possessed (such
  as bodily glorification and impassibility in Christ, despite beatific vision from the first
  instant), while the plenitude of grace in Christ as *Caput Ecclesiae* overflows through
  mystical-body solidarity to merit grace and salvation for His members.
  -/
  IP_0183_meritum_et_caput_ecclesiae : Prop

  /--
  `IP-0184` (`ST III, q. 20, a. 1-2` & `q. 21, a. 1-4`; John Damascene *De Fide Orthodoxa* III.24;
  Augustine *De Trinitate* I.7, II.1):
  Reduplicative Christological predication (`secundum quid` vs. `simpliciter`) and prayer as
  *ascensus mentis in Deum* / *interpres desiderii*: Subjection to the Father (and to Christ
  Himself as God) as well as prayer belong truly to the single `Suppositum` of the Word
  *secundum humanam naturam* without entailing inferiority *secundum divinam naturam*, and prayer
  properly manifests absolute *voluntas ut ratio*, which in Christ was always heard.
  -/
  IP_0184_subiectio_et_oratio_secundum_naturam_assumptam : Prop

  /--
  `IP-0185` (`ST III, q. 22, a. 1-6`; Augustine *De Civitate Dei* X.5-6; Heb 5-7):
  Essence of priesthood (*sacerdos est mediator inter Deum et populum*) and Augustine's axiom of
  sacrifice (*omne sacrificium visibile invisibilis sacrificii sacramentum est*): Because Christ
  unites divine and human natures in one person, He is simultaneously priest and unblemished victim
  (*hostia*), whose transient temporal oblation effects eternal expiation of guilt and punishment
  (*sacerdotium in aeternum* prefigured by Melchisedech).
  -/
  IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile : Prop

  /-- Bridge rule tying `IP-0181` to the distinction between principal and instrumental causality. -/
  bridge_IP_0181_instrumentum_coniunctum :
    IP_0181_voluntas_et_operatio_sequuntur_naturam →
    ∀ (m : ModusCausalitatisSacramentalis),
      m = ModusCausalitatisSacramentalis.causaInstrumentalis →
      m ≠ ModusCausalitatisSacramentalis.causaPrincipalis

  /-- Bridge rule tying `IP-0182` to `simpliciter` vs. `secundumQuid` non-contrariety separation. -/
  bridge_IP_0182_non_contrarietas :
    IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-0183` to `StatusViae` separation (`inVia` vs. `comprehensorBeatus`). -/
  bridge_IP_0183_status_viae :
    IP_0183_meritum_et_caput_ecclesiae →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus

  /-- Bridge rule tying `IP-0184` to Trinitarian essence identity alongside relative opposition. -/
  bridge_IP_0184_trinitas_et_subiectio :
    IP_0184_subiectio_et_oratio_secundum_naturam_assumptam →
    ∀ {EssentiaDivina : Type} (T : SystemaTrinitarium EssentiaDivina),
      T.essentiaPersonae PersonaDivina.filius = T.essentiaUnica ∧
      T.relatioConstitutiva PersonaDivina.pater ≠ T.relatioConstitutiva PersonaDivina.filius

  /-- Bridge rule tying `IP-0185` to modal fittingness (`conveniens` implies `possibile`). -/
  bridge_IP_0185_convenientia_sacerdotii :
    IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile →
    ∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p

/-- Canonical inhabitant of `ImplicitPremisesIII_Q18_Q22_DeIncarnatione` isolating `IP-0181`..`IP-0185`. -/
def defaultIP : ImplicitPremisesIII_Q18_Q22_DeIncarnatione where
  IP_0181_voluntas_et_operatio_sequuntur_naturam          := True
  IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio    := True
  IP_0183_meritum_et_caput_ecclesiae                     := True
  IP_0184_subiectio_et_oratio_secundum_naturam_assumptam := True
  IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile  := True
  bridge_IP_0181_instrumentum_coniunctum := fun _ _ hm => by
    subst hm
    decide
  bridge_IP_0182_non_contrarietas := fun _ {_ _} P x r hNS hS =>
    distinguo_simpliciter_secundumQuid P x r hNS hS
  bridge_IP_0183_status_viae := fun _ => by decide
  bridge_IP_0184_trinitas_et_subiectio := fun _ {_} T =>
    ⟨T.idemReCumEssentia PersonaDivina.filius,
     T.distinctioOppositione PersonaDivina.pater PersonaDivina.filius (by decide)⟩
  bridge_IP_0185_convenientia_sacerdotii := fun _ M p hp =>
    M.conv_impl_poss p hp

/-- Suspended baseline in which all five unstated bridge premises (`IP-0181`..`IP-0185`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesIII_Q18_Q22_DeIncarnatione where
  IP_0181_voluntas_et_operatio_sequuntur_naturam          := False
  IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio    := False
  IP_0183_meritum_et_caput_ecclesiae                     := False
  IP_0184_subiectio_et_oratio_secundum_naturam_assumptam := False
  IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile  := False
  bridge_IP_0181_instrumentum_coniunctum := fun h => False.elim h
  bridge_IP_0182_non_contrarietas        := fun h => False.elim h
  bridge_IP_0183_status_viae             := fun h => False.elim h
  bridge_IP_0184_trinitas_et_subiectio   := fun h => False.elim h
  bridge_IP_0185_convenientia_sacerdotii := fun h => False.elim h

/-! ### Modular Physical Cosmology Hook (`IP-PHYS-0181`; PhysicalCosmology flagged st_ids: none) -/

/--
@provenance st_id="III.q19.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Motus"]
@english_summary "Modular PhysicalCosmology isolation hook (IP-PHYS-0181) for III_Q18_Q22_DeIncarnatione. PhysicalCosmology flagged st_ids: none. Exists solely to certify invariance of Christ's wills, operations, merit, subjection, prayer, and priesthood when 13th-century Aristotelian/Ptolemaic cosmological hypotheses are detached."
-/
structure PhysicalCosmologyPremisesIII_Q18_Q22_DeIncarnatione [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0181` (non-blocking modular hook; PhysicalCosmology flagged `st_id`s: none):
  Aristotelian celestial-incorruptibility, celestial-motion, and four-element natural-place backdrop
  coupled exclusively to the swappable `PhysicalCosmology` typeclass to verify that core
  Christological and soteriological theorems across `ST III, qq. 18-22` remain invariant when
  detached.
  -/
  IP_PHYS_0181_motus_corporalis_et_elementa_naturae : Prop

  /-- Explicit equivalence binding `IP-PHYS-0181` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0181_iff_cosmologia :
    IP_PHYS_0181_motus_corporalis_et_elementa_naturae ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0181` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q18_Q22_DeIncarnatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q18_Q22_DeIncarnatione.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0181` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q18_Q22_DeIncarnatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q18_Q22_DeIncarnatione.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Clean Separation & Physics-Invariance Helper Lemmas -/

/-- `defaultIP` satisfies all five isolated bridge assumptions (`IP-0181`..`IP-0185`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0181_voluntas_et_operatio_sequuntur_naturam ∧
    defaultIP.IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio ∧
    defaultIP.IP_0183_meritum_et_caput_ecclesiae ∧
    defaultIP.IP_0184_subiectio_et_oratio_secundum_naturam_assumptam ∧
    defaultIP.IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, confirming non-vacuity of the bridge premises. -/
theorem defaultIP_non_trivial :
    defaultIP.IP_0181_voluntas_et_operatio_sequuntur_naturam ∧
    ¬ suspendedIP.IP_0181_voluntas_et_operatio_sequuntur_naturam ∧
    defaultIP.IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile ∧
    ¬ suspendedIP.IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-PHYS-0181` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0181_mutabilis :
    @PhysicalCosmologyPremisesIII_Q18_Q22_DeIncarnatione.IP_PHYS_0181_motus_corporalis_et_elementa_naturae
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q18_Q22_DeIncarnatione.IP_PHYS_0181_motus_corporalis_et_elementa_naturae
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- All core `IP-0181`..`IP-0185` premises remain intact when medieval `PhysicalCosmology` is detached. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.IP_0181_voluntas_et_operatio_sequuntur_naturam ∧
     defaultIP.IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio ∧
     defaultIP.IP_0183_meritum_et_caput_ecclesiae ∧
     defaultIP.IP_0184_subiectio_et_oratio_secundum_naturam_assumptam ∧
     defaultIP.IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q18_Q22_DeIncarnatione.IP_PHYS_0181_motus_corporalis_et_elementa_naturae
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0181_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0181` .. `bridge_ip_0185`) -/

/-- Deductive bridge for `IP-0181`: Christ's human operation acts as conjoined `causaInstrumentalis` (`≠ causaPrincipalis`) in true `actusHumanus` (`≠ actusHominis`). -/
theorem bridge_ip_0181_duae_operationes_instrumentum
    (P : ImplicitPremisesIII_Q18_Q22_DeIncarnatione)
    (mc : ModusCausalitatisSacramentalis) (ga : GenusActus)
    (hIP : P.IP_0181_voluntas_et_operatio_sequuntur_naturam)
    (hOp : P.IP_0181_voluntas_et_operatio_sequuntur_naturam →
      mc = ModusCausalitatisSacramentalis.causaInstrumentalis ∧ ga = GenusActus.actusHumanus) :
    mc ≠ ModusCausalitatisSacramentalis.causaPrincipalis ∧ ga ≠ GenusActus.actusHominis := by
  rcases hOp hIP with ⟨hmc, hga⟩
  rw [hmc, hga]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0182`: harmony without contrariety between *voluntas ut natura* and *voluntas ut ratio* in Christ obeys `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0182_voluntas_sensualitatis_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesIII_Q18_Q22_DeIncarnatione) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio)
    (hVol : P.IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hVol hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

/-- Deductive bridge for `IP-0185`: Christ's visible priestly sacrifice holds by fittingness (`conv_impl_poss`) while preserving unity of `EssentiaDivina` between Father and Son (`SystemaTrinitarium`). -/
theorem bridge_ip_0185_sacerdotium_christi_conveniens
    {Ess : Type}
    (P : ImplicitPremisesIII_Q18_Q22_DeIncarnatione) (M : OrdoModalis)
    (T : SystemaTrinitarium Ess) (sac : Prop)
    (hIP : P.IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile)
    (hSac : P.IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile → M.conveniens sac) :
    M.possibile sac ∧
    T.essentiaPersonae .pater = T.essentiaPersonae .filius ∧
    T.relatioConstitutiva .pater ≠ T.relatioConstitutiva .filius :=
  ⟨M.conv_impl_poss sac (hSac hIP),
   (T.idemReCumEssentia .pater).trans (T.idemReCumEssentia .filius).symm,
   T.distinctioOppositione .pater .filius (by decide)⟩

end FormalSumma.ImplicitPremises.III_Q18_Q22_DeIncarnatione
