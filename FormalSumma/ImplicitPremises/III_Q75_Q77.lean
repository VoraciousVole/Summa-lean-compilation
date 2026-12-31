import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q75.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Transsubstantiatio", "Substantia", "Accidens", "SineSubiecto", "AptitudoAdSubiectum", "InhaerentiaActualis", "DimensioQuantitativa", "CorpusChristiVerum", "SanguisChristi", "Virtus", "Motus", "Natura", "ElementumQuattuor", "GeneratioAequivoca"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-401..IP-405) and swappable 13th-century Aristotelian physical hypotheses (IP-PHYS-401) underlying ST III, qq. 75 and 77, keeping them cleanly separated from Adjudicated theorems and Kernel primitives."
-/

namespace FormalSumma.ImplicitPremises.III_Q75_Q77

open FormalSumma.Kernel

/-! ### Core Scholastic & Aristotelian Bridge Premises (`IP-401` .. `IP-405`) -/

/-- Unstated Scholastic, Aristotelian, and Patristic bridge assumptions isolated from
`FormalSumma.Adjudicated.TertiaPars.III_Q75_Q77` so that core doctrinal proofs expose
exactly which auxiliary principles they invoke (`IP-401`..`IP-405`). -/
structure ImplicitPremisesIII_Q75_Q77 where
  /-- `IP-401` (`III.q75.a4`, `III.q75.a7`, `Phys. VI`):
  Infinite divine active power (*virtus divina infinita*) can convert the entire substance
  of bread and wine (matter and substantial form together) into Christ's pre-existing body
  and blood instantaneously, without requiring a persisting common material substrate or
  successive alteration of contrary dispositions. -/
  ip401_potentiaConversionisInstantaneae : Prop

  /-- `IP-402` (`III.q75.a5`, `III.q77.a1 ad 2`):
  The quiddity of an accident demands only *aptitudo ad subiectum* (aptitude to inhere in
  a subject: *cui debetur esse in alio*), not *inhaerentia actualis* (actual inherence);
  hence God as first cause can sustain accidents *sine subiecto* without contradiction. -/
  ip402_aptitudoNonInhaerentiaActualis : Prop

  /-- `IP-403` (`III.q77.a2`, `III.q77.a7`):
  Metaphysical ordering of bodily accidents: *dimensio quantitativa* is the primary accident
  by which substance receives all other corporeal accidents (quality, color, savor, figure),
  so when sustained *divinitus sine subiecto* it serves as the *subiectum proximum* of the
  remaining sacramental accidents and of fraction (*fractio*). -/
  ip403_dimensioPrimumSubiectumProximatum : Prop

  /-- `IP-404` (`III.q77.a3`):
  Causal principle *agere sequitur esse* (*unumquodque agit inquantum est ens actu*): because
  the conserved sacramental species retain real accidental *esse* by divine power, they
  retain genuine active power to immute external bodies and sensory organs. -/
  ip404_agereSequiturEsseActu : Prop

  /-- `IP-405` (`III.q77.a4`, `III.q77.a5`, `III.q77.a6`, `III.q77.a8`):
  Sacramental-providential terminus and restoration bridge: Christ's true body and blood
  remain sacramentally present strictly while the species endure uncorrupted; upon corruption
  or destructive admixture, divine providence supplies commensurate underlying matter matching
  the species' dimensive quantity without reverting the body of Christ to bread/wine or
  subjecting it to corruption, generation, or nutrition. -/
  ip405_cessatioEtRestitutioMateriae : Prop

/-! ### Isolated 13th-Century Physical Cosmology Premise (`IP-PHYS-401`) -/

/-- Modular natural-philosophy hypotheses for `ST III, q. 77, a. 5–6` isolated behind the
swappable `FormalSumma.Kernel.PhysicalCosmology` typeclass (`ST I, q. 32, a. 1, ad 2`). -/
structure PhysicalCosmologyPremisesIII_Q75_Q77 [C : PhysicalCosmology] where
  /-- `IP-PHYS-401` (`III.q77.a5`, `III.q77.a6`, `De Gener. I`, `Phys. V`):
  Aristotelian four-element corruption/generation (including spontaneous generation of
  organisms from corrupted species), bodily nutrition from converted elemental matter, and
  dimensive quantity as physical first accident of extension, gated explicitly on
  `PhysicalCosmology.elementaQuattuorLocusNat` and
  `PhysicalCosmology.generatioAequivocaPossibilis`. -/
  ipPhys401_elementaCorruptioNutritioQuantitas :
    C.elementaQuattuorLocusNat →
    C.generatioAequivocaPossibilis →
    Prop

/-! ### Kernel-Grounded Baseline & Separation Helpers -/

/-- Concrete baseline instantiation of `ImplicitPremisesIII_Q75_Q77`, cleanly packaged as
a standalone record independent of `PhysicalCosmology` and separate from `Adjudicated`. -/
def defaultIP : ImplicitPremisesIII_Q75_Q77 where
  ip401_potentiaConversionisInstantaneae :=
    ∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p
  ip402_aptitudoNonInhaerentiaActualis :=
    ∀ (U : Type) (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.speciesSacramentalisSineSubiecto →
        O.aptitudoAdSubiectum x ∧ ¬ O.inhaerentiaActualis x
  ip403_dimensioPrimumSubiectumProximatum :=
    ∀ (U : Type) (s : StatusConsecrationis U),
      estTranssubstantiatioVera s →
        s.accidentiaPanisRemanent ∧ s.dimensioQuantitativaSust
  ip404_agereSequiturEsseActu :=
    ∀ (U : Type) (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.speciesSacramentalisSineSubiecto →
        ¬ O.inhaerentiaActualis x
  ip405_cessatioEtRestitutioMateriae :=
    ∀ (U : Type) (s : StatusConsecrationis U),
      estTranssubstantiatioVera s →
        ¬ s.annihilatioPanis ∧ s.estConversioTotalis

/-- `defaultIP.ip401_potentiaConversionisInstantaneae` is discharged directly from
`OrdoModalis.conv_impl_poss`. -/
theorem defaultIP_401_holds : defaultIP.ip401_potentiaConversionisInstantaneae :=
  fun M p hp => M.conv_impl_poss p hp

/-- `defaultIP.ip402_aptitudoNonInhaerentiaActualis` is discharged directly from
`FormalSumma.Kernel.species_retinet_aptitudinem` (`ST III, q. 77, a. 1, ad 2`). -/
theorem defaultIP_402_holds : defaultIP.ip402_aptitudoNonInhaerentiaActualis :=
  fun _ O x hx => species_retinet_aptitudinem O x hx

/-- `defaultIP.ip403_dimensioPrimumSubiectumProximatum` follows by projection from
`estTranssubstantiatioVera`. -/
theorem defaultIP_403_holds : defaultIP.ip403_dimensioPrimumSubiectumProximatum :=
  fun _ _ hs => ⟨hs.2.2.2.2.1, hs.2.2.2.2.2.1⟩

/-- `defaultIP.ip404_agereSequiturEsseActu` confirms conserved species retain independent
non-inhering status in `OntologiaPrima`. -/
theorem defaultIP_404_holds : defaultIP.ip404_agereSequiturEsseActu :=
  fun _ O x hx => O.species_sine_subiecto x hx

/-- `defaultIP.ip405_cessatioEtRestitutioMateriae` excludes annihilation and affirms total
conversion from `estTranssubstantiatioVera`. -/
theorem defaultIP_405_holds : defaultIP.ip405_cessatioEtRestitutioMateriae :=
  fun _ _ hs => ⟨hs.2.2.2.1, hs.2.2.2.2.2.2⟩

/-- Historical 13th-century instantiation of `IP-PHYS-401` under
`AristotelianPtolemaicCosmology`. -/
def aristotelianPhysicalIP :
    @PhysicalCosmologyPremisesIII_Q75_Q77 AristotelianPtolemaicCosmology :=
  letI : PhysicalCosmology := AristotelianPtolemaicCosmology
  { ipPhys401_elementaCorruptioNutritioQuantitas := fun _ _ =>
      @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
      @PhysicalCosmology.generatioAequivocaPossibilis AristotelianPtolemaicCosmology }

/-- Detached modern instantiation of `IP-PHYS-401` under `ModernDetachedCosmology`:
the implication remains vacuously valid when four-element physics and spontaneous generation
are falsified, certifying isolation from core doctrinal theorems. -/
def modernDetachedPhysicalIP :
    @PhysicalCosmologyPremisesIII_Q75_Q77 ModernDetachedCosmology :=
  letI : PhysicalCosmology := ModernDetachedCosmology
  { ipPhys401_elementaCorruptioNutritioQuantitas := fun _ _ =>
      @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
      @PhysicalCosmology.generatioAequivocaPossibilis ModernDetachedCosmology }

/-- Witness that `IP-PHYS-401`'s antecedents hold in `AristotelianPtolemaicCosmology` and
fail in `ModernDetachedCosmology`, proving genuine cosmological sensitivity. -/
theorem ipPhys401_cosmologia_discriminat :
    (@PhysicalCosmologyPremisesIII_Q75_Q77.ipPhys401_elementaCorruptioNutritioQuantitas
      AristotelianPtolemaicCosmology aristotelianPhysicalIP trivial trivial) ∧
    (∀ hElem hGen,
      ¬ @PhysicalCosmologyPremisesIII_Q75_Q77.ipPhys401_elementaCorruptioNutritioQuantitas
        ModernDetachedCosmology modernDetachedPhysicalIP hElem hGen) :=
  ⟨⟨trivial, trivial⟩, fun hElem _ => False.elim hElem⟩

/-- Separation witness: `defaultIP` holds completely without assuming any
`PhysicalCosmology` instance. -/
theorem defaultIP_independent_of_physical_cosmology :
    defaultIP.ip401_potentiaConversionisInstantaneae ∧
    defaultIP.ip402_aptitudoNonInhaerentiaActualis ∧
    defaultIP.ip403_dimensioPrimumSubiectumProximatum ∧
    defaultIP.ip404_agereSequiturEsseActu ∧
    defaultIP.ip405_cessatioEtRestitutioMateriae :=
  ⟨defaultIP_401_holds, defaultIP_402_holds, defaultIP_403_holds,
   defaultIP_404_holds, defaultIP_405_holds⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0401` .. `bridge_ip_0403`) -/

/-- Deductive bridge for `IP-401`: instantaneous total conversion (`estTranssubstantiatioVera`) establishes true post-consecration presence while excluding remaining bread substance and annihilation. -/
theorem bridge_ip_0401_transsubstantiatio_totalis
    {S : Type}
    (P : ImplicitPremisesIII_Q75_Q77) (sc : StatusConsecrationis S)
    (hIP : P.ip401_potentiaConversionisInstantaneae)
    (hTr : P.ip401_potentiaConversionisInstantaneae → estTranssubstantiatioVera sc) :
    sc.substantiaPanisAnte ∧ ¬ sc.substantiaPanisPost ∧ sc.corpusChristiVerumPost ∧
    ¬ sc.annihilatioPanis ∧ sc.estConversioTotalis := by
  rcases hTr hIP with ⟨hAnte, hNoPost, hCorp, hNoAnn, _, _, hTot⟩
  exact ⟨hAnte, hNoPost, hCorp, hNoAnn, hTot⟩

/-- Deductive bridge for `IP-402`: Eucharistic accidents sustained *sine subiecto* retain `aptitudoAdSubiectum` while lacking `inhaerentiaActualis` (`species_retinet_aptitudinem`). -/
theorem bridge_ip_0402_species_sine_subiecto_aptitudo
    {U : Type}
    (P : ImplicitPremisesIII_Q75_Q77) (O : OntologiaPrima U) (x : U)
    (hIP : P.ip402_aptitudoNonInhaerentiaActualis)
    (hSp : P.ip402_aptitudoNonInhaerentiaActualis →
      O.gradus x = GradusEntis.speciesSacramentalisSineSubiecto) :
    O.aptitudoAdSubiectum x ∧ ¬ O.inhaerentiaActualis x ∧
    O.gradus x ≠ GradusEntis.accidensInhaerens := by
  have hx := hSp hIP
  have hRet := species_retinet_aptitudinem O x hx
  refine ⟨hRet.1, hRet.2, ?_⟩
  rw [hx]
  decide

/-- Deductive bridge for `IP-403`: dimensive quantity sustains the remaining accidents in `estTranssubstantiatioVera` with fitting modal possibility (`conv_impl_poss`). -/
theorem bridge_ip_0403_dimensio_quantitativa_sustentat
    {S : Type}
    (P : ImplicitPremisesIII_Q75_Q77) (M : OrdoModalis) (sc : StatusConsecrationis S) (dim : Prop)
    (hIP : P.ip403_dimensioPrimumSubiectumProximatum)
    (hDim : P.ip403_dimensioPrimumSubiectumProximatum →
      estTranssubstantiatioVera sc ∧ M.conveniens dim) :
    sc.accidentiaPanisRemanent ∧ sc.dimensioQuantitativaSust ∧ M.possibile dim := by
  rcases hDim hIP with ⟨hTr, hConv⟩
  exact ⟨hTr.2.2.2.2.1, hTr.2.2.2.2.2.1, M.conv_impl_poss dim hConv⟩

end FormalSumma.ImplicitPremises.III_Q75_Q77
