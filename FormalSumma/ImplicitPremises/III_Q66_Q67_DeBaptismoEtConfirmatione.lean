import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Ablutio", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis", "CausaPrincipalis", "CausaInstrumentalis", "Substantia", "Accidens", "Conveniens", "Ratio", "Intentio", "Ius", "Fideiussor", "ElementumQuattuor"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0661, IP-0662, IP-0663, IP-0671, IP-0672) and the modular PhysicalCosmology hook (IP-PHYS-0661; zero flagged articles) for cluster III_Q66_Q67_DeBaptismoEtConfirmatione (ST III, qq. 66-67, 20 articles)."
-/

namespace FormalSumma.ImplicitPremises.III_Q66_Q67_DeBaptismoEtConfirmatione

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0661` .. `IP-0672`) -/

/--
@provenance st_id="III.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Ablutio", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis", "CausaPrincipalis", "CausaInstrumentalis", "Substantia", "Accidens", "Intentio"]
@english_summary "Record isolating five unstated Scholastic, Aristotelian, and Patristic bridge premises required across ST III, qq. 66-67 (tripartite sacramental signification, hylomorphic integrity of matter and form, non-reiteration and analogical threefold Baptism, instrumental ministerial mediation, and singular form plus sponsor suretyship) as plain Prop fields so inhabitation is directly witnessable without embedding hidden assumptions in Adjudicated theorems."
-/
structure ImplicitPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione where
  /--
  `IP-0661` (`ST III, q. 66, aa. 1-2`; Augustine *In Ioan.* tr. 80;
  Aristotle *Metaph.* V / *Phys.* II on instrumental causality):
  Tripartite sacramental causality — the exterior washing (*sacramentum tantum*)
  operates as an instrumental sign deriving sanctifying power (*virtus*) from Christ's
  Passion to imprint the baptismal character (*res et sacramentum*) and confer inward
  justifying grace (*res tantum*), so Baptism is never reduced to a bare washing.
  -/
  IP_0661_causalitas_instrumentalis_et_triplex_significatio : Prop

  /--
  `IP-0662` (`ST III, q. 66, aa. 3-6`; Aristotle *Categories* 5 & *Metaph.* VII-VIII;
  Augustine *In Ioan.* tr. 80: *accedit verbum ad elementum*):
  Hylomorphic determination of sacramental matter and form — water retains validity
  under accidental alteration so long as its substantial species endures, whereas
  substantial conversion into another liquid invalidates the matter; and the explicit
  Trinitarian word formally determines the washing to its sanctifying signification
  (with the primitive *in nomine Christi* form valid only insofar as the name of
  Christ implicitly signifies the whole Trinity by divine dispensation).
  -/
  IP_0662_integritas_speciei_materiae_et_determinatio_formae : Prop

  /--
  `IP-0663` (`ST III, q. 66, aa. 9, 11-12`; Augustine *Contra Ep. Parmen.* II.13;
  John Damascene *De Fide Orthodoxa* IV.9):
  Analogy of bodily generation and indelible character — spiritual regeneration
  mirrors natural birth in occurring *per se* once and conforms to the single death
  of Christ (Rom. 6:3-4); hence valid Baptism of Water imprints an indelible
  character blocking reiteration, while Baptism of Blood and of the Spirit supply
  remission of sins analogically without being univocal sacraments or imprinting a
  character.
  -/
  IP_0663_regeneratio_unica_et_analogia_baptismatum : Prop

  /--
  `IP-0671` (`ST III, q. 67, aa. 1-5`; Pseudo-Dionysius *De Eccles. Hier.* V;
  Augustine *In Ioan.* tr. 6 & *Contra Litt. Petil.* III):
  Separation of principal and instrumental agency in the minister — Christ remains
  the sole *causa principalis* of Baptism; consequently validity requires due matter,
  due form, and the *intentio faciendi quod facit Ecclesia*, independent of the
  minister's clerical order, sex, moral state, or prior baptism, whereas licit
  solemn exercise is governed by ecclesiastical hierarchy except in necessity.
  -/
  IP_0671_mediatio_instrumentalis_sub_christo_principali : Prop

  /--
  `IP-0672` (`ST III, q. 67, aa. 6-8`; Pseudo-Dionysius *De Eccles. Hier.* II;
  canonical *fideiussio* principle):
  Singularity of the instrumental form and fiduciary sponsorship — the essential
  formula *ego te baptizo* signifies one instrumental minister, excluding simultaneous
  joint ministers for a single sacrament; and voluntarily raising the baptized from
  the sacred font establishes a *fideiussio* (suretyship) binding the sponsor to
  Christian instruction, especially when parents fail to provide it.
  -/
  IP_0672_unicitas_ministri_et_fideiussio_patrini : Prop

/-- Canonical active inhabitant of `ImplicitPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione`
witnessing inhabitation across `IP-0661`..`IP-0672`. -/
def defaultIP : ImplicitPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione where
  IP_0661_causalitas_instrumentalis_et_triplex_significatio  := True
  IP_0662_integritas_speciei_materiae_et_determinatio_formae := True
  IP_0663_regeneratio_unica_et_analogia_baptismatum          := True
  IP_0671_mediatio_instrumentalis_sub_christo_principali     := True
  IP_0672_unicitas_ministri_et_fideiussio_patrini            := True

/-- Suspended baseline withholding all five bridge premises (`IP-0661`..`IP-0672`)
to certify explicit separation from Adjudicated theorems. -/
def suspendedIP : ImplicitPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione where
  IP_0661_causalitas_instrumentalis_et_triplex_significatio  := False
  IP_0662_integritas_speciei_materiae_et_determinatio_formae := False
  IP_0663_regeneratio_unica_et_analogia_baptismatum          := False
  IP_0671_mediatio_instrumentalis_sub_christo_principali     := False
  IP_0672_unicitas_ministri_et_fideiussio_patrini            := False

/-! ### Modular `PhysicalCosmology` Hook (`IP-PHYS-0661`; 0 Flagged Articles) -/

/--
@provenance st_id="III.q66.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "LocusNaturalis", "CorpusCaeleste", "MotusOrbiumCaelestium"]
@english_summary "Modular PhysicalCosmology hook for cluster III_Q66_Q67_DeBaptismoEtConfirmatione referencing IP-PHYS-0661. PhysicalCosmology flagged st_ids: none (0 articles in ST III, qq. 66-67 depend on 13th-century Aristotelian/Ptolemaic cosmology); this hook isolates any historical four-element reading of water and certifies invariance under ModernDetachedCosmology."
-/
structure PhysicalCosmologyPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0661` (`ST III, qq. 66-67`; PhysicalCosmology flagged st_ids: none):
  No article in `III_Q66_Q67_DeBaptismoEtConfirmatione` requires 13th-century
  celestial or four-element physical hypotheses; this optional hook binds explicitly
  to `PhysicalCosmology.elementaQuattuorLocusNat` and the related bundle fields so
  downstream proofs can verify detachment under `ModernDetachedCosmology`.
  -/
  IP_PHYS_0661_cosmologia_hook_inactiva : Prop

  /-- Explicit linkage binding `IP-PHYS-0661` to `PhysicalCosmology` fields. -/
  ip_phys_0661_iff_cosmologia :
    IP_PHYS_0661_cosmologia_hook_inactiva ↔
      (PC.elementaQuattuorLocusNat ∧
       PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium)

/-- Historical 13th-century instantiation of `IP-PHYS-0661` under
`AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0661` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology)
    Iff.rfl

/-! ### Inhabitation, Separation, and Physics-Detachment Witnesses -/

/-- `defaultIP` activates all five isolated bridge premises (`IP-0661`..`IP-0672`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0661_causalitas_instrumentalis_et_triplex_significatio ∧
    defaultIP.IP_0662_integritas_speciei_materiae_et_determinatio_formae ∧
    defaultIP.IP_0663_regeneratio_unica_et_analogia_baptismatum ∧
    defaultIP.IP_0671_mediatio_instrumentalis_sub_christo_principali ∧
    defaultIP.IP_0672_unicitas_ministri_et_fideiussio_patrini :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` and `suspendedIP` are non-trivially distinct. -/
theorem defaultIP_ne_suspendedIP :
    defaultIP.IP_0661_causalitas_instrumentalis_et_triplex_significatio ∧
    ¬ suspendedIP.IP_0661_causalitas_instrumentalis_et_triplex_significatio :=
  ⟨trivial, id⟩

/-- `IP-PHYS-0661` holds under `AristotelianPtolemaicCosmology` and fails under
`ModernDetachedCosmology`, confirming clean isolation from core sacramental premises. -/
theorem ip_phys_0661_cosmologia_discriminat :
    @PhysicalCosmologyPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione.IP_PHYS_0661_cosmologia_hook_inactiva
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione.IP_PHYS_0661_cosmologia_hook_inactiva
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial, trivial⟩, fun h => h.1⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0661` .. `bridge_ip_0663`) -/

/-- Deductive bridge for `IP-0661`: Baptism exhibits tripartite sacramental non-collapse (`TriplexSacramentum`) under `causaInstrumentalis` (`≠ causaPrincipalis`). -/
theorem bridge_ip_0661_triplex_baptismi_structura
    {α : Type}
    (P : ImplicitPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione)
    (T : TriplexSacramentum α α α) (mc : ModusCausalitatisSacramentalis)
    (hIP : P.IP_0661_causalitas_instrumentalis_et_triplex_significatio)
    (hTri : P.IP_0661_causalitas_instrumentalis_et_triplex_significatio →
      T.sacramentumTantum ≠ T.resEtSacramentum ∧
      T.resEtSacramentum ≠ T.resTantum ∧
      mc = ModusCausalitatisSacramentalis.causaInstrumentalis) :
    T.sacramentumTantum ≠ T.resEtSacramentum ∧
    T.resEtSacramentum ≠ T.resTantum ∧
    mc ≠ ModusCausalitatisSacramentalis.causaPrincipalis := by
  rcases hTri hIP with ⟨h12, h23, hmc⟩
  rw [hmc]
  exact ⟨h12, h23, by decide⟩

/-- Deductive bridge for `IP-0662`: invocation of the explicit Trinity in Baptism expresses one `EssentiaDivina` across three distinct `PersonaDivina` (`SystemaTrinitarium`). -/
theorem bridge_ip_0662_forma_trinitaria_baptismi
    {Ess : Type}
    (P : ImplicitPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione) (T : SystemaTrinitarium Ess)
    (hIP : P.IP_0662_integritas_speciei_materiae_et_determinatio_formae)
    (hForm : P.IP_0662_integritas_speciei_materiae_et_determinatio_formae →
      PersonaDivina.pater ≠ PersonaDivina.filius ∧
      PersonaDivina.filius ≠ PersonaDivina.spiritusSanctus) :
    T.essentiaPersonae .pater = T.essentiaPersonae .filius ∧
    T.essentiaPersonae .filius = T.essentiaPersonae .spiritusSanctus ∧
    T.relatioConstitutiva .pater ≠ T.relatioConstitutiva .filius ∧
    T.relatioConstitutiva .filius ≠ T.relatioConstitutiva .spiritusSanctus := by
  rcases hForm hIP with ⟨hPF, hFS⟩
  exact ⟨(T.idemReCumEssentia .pater).trans (T.idemReCumEssentia .filius).symm,
         (T.idemReCumEssentia .filius).trans (T.idemReCumEssentia .spiritusSanctus).symm,
         T.distinctioOppositione .pater .filius hPF,
         T.distinctioOppositione .filius .spiritusSanctus hFS⟩

/-- Deductive bridge for `IP-0663`: Baptism of water, blood, and desire are denominated by `analogiaAttributionis` (excluding univocity/equivocity) under `supp_impl_poss`. -/
theorem bridge_ip_0663_baptismus_flaminis_sanguinis_analogia
    (P : ImplicitPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione)
    (M : OrdoModalis) (a : AnalogiaEntis) (salus : Prop)
    (hIP : P.IP_0663_regeneratio_unica_et_analogia_baptismatum)
    (hBap : P.IP_0663_regeneratio_unica_et_analogia_baptismatum →
      a = AnalogiaEntis.analogiaAttributionis ∧ M.necessariumExSuppositione salus) :
    a ≠ AnalogiaEntis.univocum ∧ a ≠ AnalogiaEntis.aequivocum ∧ M.possibile salus := by
  rcases hBap hIP with ⟨ha, hSupp⟩
  rw [ha]
  exact ⟨by decide, by decide, M.supp_impl_poss salus hSupp⟩

end FormalSumma.ImplicitPremises.III_Q66_Q67_DeBaptismoEtConfirmatione
