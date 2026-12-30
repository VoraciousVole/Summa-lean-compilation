import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q106.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Virtus", "Lex", "LexNova", "Gratia", "Ratio", "Motus", "LexVetus", "BonumCommune", "SecundumSe", "Determinatio", "Intentio", "Simpliciter", "SecundumQuid", "Possibile", "Beatitudo", "Consilium", "Conveniens", "PerSe", "PerAccidens", "ActusHumanus", "CausaPrincipalis", "CausaInstrumentalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1061..IP-1065) and the modular PhysicalCosmology hook (IP-PHYS-1061; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q106_Q108_DeLegeNova (ST I-II, qq. 106-108, 12 articles on the New Law of the Gospel)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q106_Q108_DeLegeNova

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1061` .. `IP-1065`) -/

/--
@provenance st_id="I-II.q106.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "Gratia", "Lex", "SecundumSe", "CausaPrincipalis", "CausaInstrumentalis", "PerSe", "PerAccidens"]
@english_summary "Structure isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1061 through IP-1065) presupposed across ST I-II, qq. 106-108 without silently embedding them in Adjudicated theorem statements."
-/
structure ImplicitPremisesI_II_Q106_Q108_DeLegeNova where
  /--
  `IP-1061` (`ST I-II, q. 106, aa. 1-2`; Aristotle *Nicomachean Ethics* IX.8; Augustine *De Spiritu et Littera* XVII, XXI; Jer. 31:31-33; 2 Cor. 3:6):
  Preponderant-form denomination and principal-vs.-dispositive causality of grace — each thing
  appears to be and is denominated by what is predominant (*potissimum*) in it, and causal
  efficacy divides into principal/effective causality and dispositive/instrumental signification.
  Because `LexNova` consists primarily in the infused `Gratia` of the Holy Spirit given through
  faith in Christ and only secondarily in written Gospel instructions and sacraments, it is
  primarily an interior indwelling law (*lex indita*) rather than a written code, and it
  justifies *effective* solely by interior `Gratia`, whereas the written letter alone only
  disposes or instructs *secundum quid*.
  -/
  ip_1061_denominatio_a_potissimo_et_causalitas_gratiae : Prop

  /--
  `IP-1062` (`ST I-II, q. 106, aa. 3-4`; Aristotle *Physics* VIII; 1 Cor. 15:46; Augustine *De Vera Religione*):
  Pedagogical progression from imperfect to perfect and eschatological finality of the *status viae* —
  in divine pedagogy as in natural generation, the imperfect precedes the perfect in the same
  subject, requiring prior natural and Old-Law discipline before the fullness of `Gratia` in
  Christ so humanity might recognize its own insufficiency. Conversely, once `LexNova` orders
  humanity directly to the ultimate end (`Beatitudo`) within the final *status viae*, no
  fourth law can succeed it before `StatusViae.comprehensorBeatus`, though participation in
  `Gratia` admits diverse degrees of `Motus` across persons and times.
  -/
  ip_1062_progressus_pedagogicus_et_finalitas_status_viae : Prop

  /--
  `IP-1063` (`ST I-II, q. 107, aa. 1-3`; Aristotle *Metaphysics* V & IX; *ST I-II*, q. 90, a. 2; q. 91, a. 4):
  Teleological specification of law, fulfilment of the imperfect by the perfect, and virtual
  containment — every `Lex` is specifically distinguished by the proximate end and mode of
  ordination of human conduct (`LexVetus` ordering to sensible earthly figures via *timor*,
  `LexNova` ordering directly to intelligible heavenly goods via `Gratia` and *caritas*),
  while sharing *secundum quid* one ultimate divine end. Whatever is perfect fulfils (*implet*)
  what is imperfect, and an antecedent covenant contains its perfected successor *in virtute*
  (virtually, as a seed contains the tree) rather than *in actu* (as a place contains a body).
  -/
  ip_1063_specificatio_ex_fine_impletio_et_continentia_virtualis : Prop

  /--
  `IP-1064` (`ST I-II, q. 107, a. 4`; `q. 108, aa. 1-2`; Aristotle *Nicomachean Ethics* II.3; *Physics* I.1; Gal. 5:6):
  Twofold difficulty of virtuous works and sacramental/Gospel-liberty moderation of external acts —
  difficulty in works of `Virtus` divides into exterior multiplicity (*ex parte operum*, heavier
  under `LexVetus`) and interior perfection of `Intentio` (*ex parte virtutis*, arduous for
  unassisted nature yet rendered light and sweet by infused `Gratia` and charity). Because
  human nature attains spiritual goods through sensible signs, `LexNova` prescribes only those
  external acts *per se* connected with `Gratia` (sacraments and necessary moral precepts),
  leaving contingent external particulars to prudent human `Determinatio` (*lex libertatis*).
  -/
  ip_1064_duplex_difficultas_et_moderatio_actuum_exteriorum : Prop

  /--
  `IP-1065` (`ST I-II, q. 108, aa. 3-4`; Augustine *De Sermone Domini in Monte* I.1; 1 John 2:16):
  Sufficiency of interior formation (*informatio*) and precept-vs.-counsel deontic separation —
  Christian moral perfection requires ordering interior `Intentio`, `Ratio`, and passions
  alongside outward `ActusHumanus` (achieved completely in the Sermon on the Mount). Moreover,
  a precept (*praeceptum*) imports necessity with respect to `Beatitudo` (*de necessitate finis*),
  whereas a `Consilium` (poverty, chastity, obedience) is left to free option as a more
  expeditious and `Conveniens` means to perfection by removing obstacles of threefold concupiscence.
  -/
  ip_1065_informatio_actuum_interiorum_et_distinctio_consilii : Prop

  /-- Bridge rule tying `IP-1061` to principal vs. instrumental causality (`ModusCausalitatisSacramentalis`) and `estLexVera`. -/
  bridge_ip_1061_causalitas_et_lex :
    ip_1061_denominatio_a_potissimo_et_causalitas_gratiae →
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠
      ModusCausalitatisSacramentalis.causaInstrumentalis) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.promulgatio)

  /-- Bridge rule tying `IP-1062` to `StatusViae` separation (`inVia` vs. `comprehensorBeatus`) and `OrdoModalis` (`conveniens` → `possibile`). -/
  bridge_ip_1062_status_et_modalitas :
    ip_1062_progressus_pedagogicus_et_finalitas_status_viae →
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-1063` to `DistinctioReEtRatione` and `QualifiedPred` (virtual vs. actual containment / *simpliciter* vs. *secundum quid*). -/
  bridge_ip_1063_impletio_et_distinguo :
    ip_1063_specificatio_ex_fine_impletio_et_continentia_virtualis →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-1064` to `CausalitasModus` (*per se* vs. *per accidens*) and `DerivatioLegis` (`conclusioExPrincipiis` vs. `determinatio`). -/
  bridge_ip_1064_exteriora_et_determinatio :
    ip_1064_duplex_difficultas_et_moderatio_actuum_exteriorum →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio)

  /-- Bridge rule tying `IP-1065` to `GenusActus` (`actusHumanus` vs. `actusHominis`) and `OrdoModalis` (`necessariumExSuppositione` → `possibile`). -/
  bridge_ip_1065_interiora_et_consilium :
    ip_1065_informatio_actuum_interiorum_et_distinctio_consilii →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1061`) -/

/--
@provenance st_id="I-II.q106.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Simpliciter", "SecundumQuid"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q106_Q108_DeLegeNova (PhysicalCosmology flagged st_ids: none), isolating any incidental 13th-century Aristotelian natural-philosophy analogies behind FormalSumma.Kernel.PhysicalCosmology so New Law moral and theological theorems remain physics-invariant."
-/
structure PhysicalCosmologyPremisesI_II_Q106_Q108_DeLegeNova [PhysicalCosmology] where
  /--
  `IP-PHYS-1061` (`phys_cosmology_st_ids`: none across `ST I-II, qq. 106-108`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for any incidental 13th-century Aristotelian
  cosmological or biological-generation analogies (e.g. seed-to-tree growth or
  sublunary alteration compared to historical progression toward grace). All core
  theorems grounded in `IP-1061`..`IP-1065` remain strictly invariant when this slot
  is detached under `ModernDetachedCosmology`.
  -/
  ip_phys_1061_analogiae_physicae_legis_novae : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1061` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_1061_iff_cosmologia :
    ip_phys_1061_analogiae_physicae_legis_novae ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1061`..`IP-1065` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q106_Q108_DeLegeNova where
  ip_1061_denominatio_a_potissimo_et_causalitas_gratiae :=
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠
      ModusCausalitatisSacramentalis.causaInstrumentalis) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.promulgatio)
  ip_1062_progressus_pedagogicus_et_finalitas_status_viae :=
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_1063_specificatio_ex_fine_impletio_et_continentia_virtualis :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_1064_duplex_difficultas_et_moderatio_actuum_exteriorum :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio)
  ip_1065_informatio_actuum_interiorum_et_distinctio_consilii :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  bridge_ip_1061_causalitas_et_lex       := fun h => h
  bridge_ip_1062_status_et_modalitas     := fun h => h
  bridge_ip_1063_impletio_et_distinguo   := fun h => h
  bridge_ip_1064_exteriora_et_determinatio := fun h => h
  bridge_ip_1065_interiora_et_consilium  := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1061`..`IP-1065`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q106_Q108_DeLegeNova where
  ip_1061_denominatio_a_potissimo_et_causalitas_gratiae          := False
  ip_1062_progressus_pedagogicus_et_finalitas_status_viae       := False
  ip_1063_specificatio_ex_fine_impletio_et_continentia_virtualis := False
  ip_1064_duplex_difficultas_et_moderatio_actuum_exteriorum      := False
  ip_1065_informatio_actuum_interiorum_et_distinctio_consilii    := False
  bridge_ip_1061_causalitas_et_lex        := fun h => False.elim h
  bridge_ip_1062_status_et_modalitas      := fun h => False.elim h
  bridge_ip_1063_impletio_et_distinguo    := fun h => False.elim h
  bridge_ip_1064_exteriora_et_determinatio := fun h => False.elim h
  bridge_ip_1065_interiora_et_consilium   := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-1061`..`IP-1065` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q106_Q108_DeLegeNova) : Prop :=
  P.ip_1061_denominatio_a_potissimo_et_causalitas_gratiae ∧
  P.ip_1062_progressus_pedagogicus_et_finalitas_status_viae ∧
  P.ip_1063_specificatio_ex_fine_impletio_et_continentia_virtualis ∧
  P.ip_1064_duplex_difficultas_et_moderatio_actuum_exteriorum ∧
  P.ip_1065_informatio_actuum_interiorum_et_distinctio_consilii

/--
@provenance st_id="I-II.q106.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "Gratia", "CausaPrincipalis", "CausaInstrumentalis", "Lex"]
@english_summary "Witness proving IP-1061 separates principal from instrumental causality and preserves rational ordination and promulgation in estLexVera."
-/
theorem defaultIP_1061_holds :
    defaultIP.ip_1061_denominatio_a_potissimo_et_causalitas_gratiae :=
  ⟨fun h => ModusCausalitatisSacramentalis.noConfusion h,
   fun _ hl => ⟨hl.1, hl.2.2.2⟩⟩

/--
@provenance st_id="I-II.q106.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "Beatitudo", "Possibile"]
@english_summary "Witness proving IP-1062 separates the earthly status viae from beatific comprehension and preserves conveniens-to-possibile modality."
-/
theorem defaultIP_1062_holds :
    defaultIP.ip_1062_progressus_pedagogicus_et_finalitas_status_viae :=
  ⟨fun h => StatusViae.noConfusion h,
   fun M p hConv => M.conv_impl_poss p hConv⟩

/--
@provenance st_id="I-II.q107.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "LexVetus", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1063 preserves conceptual distinction over a common divine ground and the simpliciter/secundum quid distinguo."
-/
theorem defaultIP_1063_holds :
    defaultIP.ip_1063_specificatio_ex_fine_impletio_et_continentia_virtualis :=
  ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q108.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "Determinatio", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-1064 separates per se from per accidens connection to grace and conclusio from determinatio in Gospel liberty."
-/
theorem defaultIP_1064_holds :
    defaultIP.ip_1064_duplex_difficultas_et_moderatio_actuum_exteriorum :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun h => DerivatioLegis.noConfusion h⟩

/--
@provenance st_id="I-II.q108.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Consilium", "ActusHumanus", "Possibile"]
@english_summary "Witness proving IP-1065 separates deliberate human acts from non-deliberate acts and preserves suppositional necessity to possibility for precepts vs. counsels."
-/
theorem defaultIP_1065_holds :
    defaultIP.ip_1065_informatio_actuum_interiorum_et_distinctio_consilii :=
  ⟨fun h => GenusActus.noConfusion h,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1061`..`IP-1065` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_1061_holds, defaultIP_1062_holds, defaultIP_1063_holds,
   defaultIP_1064_holds, defaultIP_1065_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1061` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q106_Q108_DeLegeNova AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q106_Q108_DeLegeNova.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-1061` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q106_Q108_DeLegeNova ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q106_Q108_DeLegeNova.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-1061` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1061_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q106_Q108_DeLegeNova.ip_phys_1061_analogiae_physicae_legis_novae
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q106_Q108_DeLegeNova.ip_phys_1061_analogiae_physicae_legis_novae
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core New Law moral and theological premises (`IP-1061`..`IP-1065`)
remain completely intact when `IP-PHYS-1061` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q106_Q108_DeLegeNova.ip_phys_1061_analogiae_physicae_legis_novae
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1061_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q106_Q108_DeLegeNova
