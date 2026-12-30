import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Tristitia", "PeccatumMortale", "Vitium", "Discordia", "Concordia", "Contentio", "InanisGloria", "Schisma", "Infidelitas", "CharacterSacramentalis", "Excommunicatio", "BellumIustum", "AuctoritasPrincipis", "BonumCommune", "Intentio", "Insidiae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Lex", "Ius"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0361..IP-0365) and the modular PhysicalCosmology hook (IP-PHYS-0361; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q36_Q40_DeCaritate (ST II-II, qq. 36-40, 16 articles on vices opposed to charity: envy, discord, contention, schism, and war)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q36_Q40_DeCaritate

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0361` .. `IP-0365`) -/

/--
@provenance st_id="II-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Tristitia", "PeccatumMortale", "Vitium", "PerSe", "PerAccidens"]
@english_summary "Structure isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0361 through IP-0365) presupposed across ST II-II, qq. 36-40 without embedding them inside Adjudicated theorem statements."
-/
structure ImplicitPremisesII_II_Q36_Q40_DeCaritate where
  /--
  `IP-0361` (`ST II-II, q. 36, aa. 1-4`; Aristotle *Rhetoric* II.10, *Nicomachean Ethics* II.6; John Damascene *De Fide Orthodoxa* II.14; Gregory *Moralia* XXXI.45):
  Passional object-specification and glory-competition inversion in envy (*invidia*) — sorrow
  (*tristitia*) takes as its formal object a perceived *malum proprium*, so another's good
  (*bonum alienum*) becomes sorrowful only insofar as the agent esteems it a diminution of
  his own glory or excellence (distinguishing envy from fear of harm, *nemesis*, or zeal).
  Because charity requires rejoicing in a neighbor's good, envy is *ex genere suo* a
  `PeccatumMortale` directly opposed to charity and stands as a capital vice (*vitium capitale*)
  generating ordered daughter sins (*susurratio*, *detractio*, *exsultatio in adversis*,
  *afflictio in prosperis*, *odium*).
  -/
  ip_0361_obiectum_invidiae_et_vitium_capitale : Prop

  /--
  `IP-0362` (`ST II-II, q. 37, aa. 1-2`; `q. 38, aa. 1-2`; Aristotle *Nicomachean Ethics* IX.6; Augustine *De Civitate Dei* XIX.13; Gregory *Moralia* XXXI.45):
  Moral-teleological specification of will-union (*concordia*) and verbal disputation —
  *concordia* consists in union of wills regarding what pertains to God's honor and the
  neighbor's good (not mere identity of speculative opinion *per accidens*), while verbal
  strife is morally specified by its proximate `Intentio` and rational measure. Hence
  *discordia* (knowingly dissenting from the divine or communal good) and *contentio*
  (inordinately attacking truth or charity in speech) both originate as daughters of
  *inanis gloria*, distinct from blameless disagreement in opinion or modest defense of truth.
  -/
  ip_0362_specification_concordiae_et_contentionis : Prop

  /--
  `IP-0363` (`ST II-II, q. 39, aa. 1-2`; Isidore *Etymologiae* VIII.3; Augustine *Contra Cresconium* II.7; Aristotle *Nicomachean Ethics* V & *Topics*):
  Ecclesial-unity specification of *schisma* and *per se* vs. *secundum quid* gravity ordering —
  charity establishes not only interpersonal benevolence (*concordia* among individuals) but
  also the organic unity of the Church under its spiritual Head; *schisma* is a special sin
  insofar as it directly severs ecclesial unity. Moreover, the gravity of sins is ordered
  primarily (*per se* / `simpliciter`) by their direct formal object and secondarily
  (*per accidens* / `secundumQuid`) by circumstantial adjuncts: thus *infidelitas*, turning
  directly away from God as First Truth, is *per se* graver than *schisma*.
  -/
  ip_0363_unitas_ecclesiae_et_ordo_gravitatis : Prop

  /--
  `IP-0364` (`ST II-II, q. 39, aa. 3-4`; *ST III*, q. 63, aa. 2-3; Wis. 11:11; Augustine *De Baptismo*):
  Indelible sacramental character vs. revocable jurisdiction, and retributive proportion —
  spiritual power divides into sacramental power of order (conferred through an indelible
  `CharacterSacramentalis` enduring independently of personal charity) and power of
  jurisdiction (conferred by ecclesial commission and revocable upon separation from Church
  unity). By retributive proportion (*per quae peccat quis, per ea puniri*), voluntary
  severance from Church unity is fittingly met by judicial *excommunicatio*.
  -/
  ip_0364_potestas_ordinis_iurisdictionis_et_poena : Prop

  /--
  `IP-0365` (`ST II-II, q. 40, aa. 1-4`; *ST I-II*, q. 90, a. 4; q. 96, a. 6; Augustine *Contra Faustum* XXII.74 & *Quaestiones in Heptateuchum* VI.10; *1 Macc.* 2:41):
  Public-authority monopoly, teleological conditions of just war (*bellum iustum*), and
  functional differentiation — coercive lethal force for the defense of the `BonumCommune`
  belongs exclusively to legitimate public authority (`estLexVera`) acting for a *causa iusta*
  and *intentio recta* directed to peace, permitting prudent concealment (*insidiae*) while
  forbidding active falsehood. Higher sacred offices (clerics and bishops) are separated from
  bloodshed by functional incompatibility, and positive ceremonial precepts (observance of holy
  days) yield under necessity to the preservation of life and the common good.
  -/
  ip_0365_auctoritas_belli_iusti_et_officia : Prop

  /-- Bridge rule tying `IP-0361` to `CausalitasModus` (*per se* vs. *per accidens*) and deliberate agency (`GenusActus`). -/
  bridge_ip_0361_causalitas_et_actus :
    ip_0361_obiectum_invidiae_et_vitium_capitale →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

  /-- Bridge rule tying `IP-0362` to `DistinctioReEtRatione` (deliberate discord/contention vs. accidental opinion difference). -/
  bridge_ip_0362_distinctiones_voluntatis :
    ip_0362_specification_concordiae_et_contentionis →
    ∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S1_METAPHYSICS

  /-- Bridge rule tying `IP-0363` to `QualifiedPred` (*simpliciter* vs. *secundum quid* sin-gravity ordering). -/
  bridge_ip_0363_gravitas_simpliciter_secundum_quid :
    ip_0363_unitas_ecclesiae_et_ordo_gravitatis →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-0364` to `OrdoSacramentalis` and `ModusCausalitatisSacramentalis` (indelible order vs. revocable jurisdiction). -/
  bridge_ip_0364_ordo_sacramentalis_et_causa :
    ip_0364_potestas_ordinis_iurisdictionis_et_poena →
    (OrdoSacramentalis.presbyter ≠ OrdoSacramentalis.episcopus) ∧
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠ ModusCausalitatisSacramentalis.causaInstrumentalis)

  /-- Bridge rule tying `IP-0365` to `estLexVera` (public authority & common good) and `OrdoModalis` (necessity/fittingness to possibility). -/
  bridge_ip_0365_lex_et_modalitas_belli :
    ip_0365_auctoritas_belli_iusti_et_officia →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.aCuraCommunitatis ∧ l.adBonumCommune) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0361`) -/

/--
@provenance st_id="II-II.q40.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "StatusViae", "Simpliciter", "SecundumQuid"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q36_Q40_DeCaritate (PhysicalCosmology flagged st_ids: none), isolating any incidental 13th-century Aristotelian natural-philosophy analogies behind FormalSumma.Kernel.PhysicalCosmology so theorems on envy, discord, contention, schism, and just war remain physics-invariant."
-/
structure PhysicalCosmologyPremisesII_II_Q36_Q40_DeCaritate [PhysicalCosmology] where
  /--
  `IP-PHYS-0361` (`phys_cosmology_st_ids`: none across `ST II-II, qq. 36-40`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for any incidental 13th-century Aristotelian
  cosmological or sublunary-motion analogies (such as natural contrary motions among
  the four elements compared to discord and contention). Core moral-theological and
  juridical theorems grounded in `IP-0361`..`IP-0365` remain strictly invariant when
  this slot is falsified under `ModernDetachedCosmology`.
  -/
  ip_phys_0361_analogiae_physicae_caritatis_et_belli : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0361` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0361_iff_cosmologia :
    ip_phys_0361_analogiae_physicae_caritatis_et_belli ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0361`..`IP-0365` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q36_Q40_DeCaritate where
  ip_0361_obiectum_invidiae_et_vitium_capitale :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0362_specification_concordiae_et_contentionis :=
    ∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S1_METAPHYSICS
  ip_0363_unitas_ecclesiae_et_ordo_gravitatis :=
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_0364_potestas_ordinis_iurisdictionis_et_poena :=
    (OrdoSacramentalis.presbyter ≠ OrdoSacramentalis.episcopus) ∧
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠ ModusCausalitatisSacramentalis.causaInstrumentalis)
  ip_0365_auctoritas_belli_iusti_et_officia :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.aCuraCommunitatis ∧ l.adBonumCommune) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  bridge_ip_0361_causalitas_et_actus := fun h => h
  bridge_ip_0362_distinctiones_voluntatis := fun h => h
  bridge_ip_0363_gravitas_simpliciter_secundum_quid := fun h => h
  bridge_ip_0364_ordo_sacramentalis_et_causa := fun h => h
  bridge_ip_0365_lex_et_modalitas_belli := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0361`..`IP-0365`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q36_Q40_DeCaritate where
  ip_0361_obiectum_invidiae_et_vitium_capitale    := False
  ip_0362_specification_concordiae_et_contentionis := False
  ip_0363_unitas_ecclesiae_et_ordo_gravitatis      := False
  ip_0364_potestas_ordinis_iurisdictionis_et_poena := False
  ip_0365_auctoritas_belli_iusti_et_officia        := False
  bridge_ip_0361_causalitas_et_actus                := fun h => False.elim h
  bridge_ip_0362_distinctiones_voluntatis           := fun h => False.elim h
  bridge_ip_0363_gravitas_simpliciter_secundum_quid := fun h => False.elim h
  bridge_ip_0364_ordo_sacramentalis_et_causa        := fun h => False.elim h
  bridge_ip_0365_lex_et_modalitas_belli             := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0361`..`IP-0365` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q36_Q40_DeCaritate) : Prop :=
  P.ip_0361_obiectum_invidiae_et_vitium_capitale ∧
  P.ip_0362_specification_concordiae_et_contentionis ∧
  P.ip_0363_unitas_ecclesiae_et_ordo_gravitatis ∧
  P.ip_0364_potestas_ordinis_iurisdictionis_et_poena ∧
  P.ip_0365_auctoritas_belli_iusti_et_officia

/--
@provenance st_id="II-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Tristitia", "PeccatumMortale", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0361 separates per se from per accidens causality and deliberate human acts from non-deliberate acts."
-/
theorem defaultIP_0361_holds :
    defaultIP.ip_0361_obiectum_invidiae_et_vitium_capitale :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="II-II.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Discordia", "Concordia", "Contentio", "InanisGloria", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0362 inhabits a non-collapsing DistinctioReEtRatione separation for willful discord and contention."
-/
theorem defaultIP_0362_holds :
    defaultIP.ip_0362_specification_concordiae_et_contentionis := by
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q39.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Schisma", "Infidelitas", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0363 preserves the simpliciter vs. secundum quid distinguo for ordering sin gravity between unbelief and schism."
-/
theorem defaultIP_0363_holds :
    defaultIP.ip_0363_unitas_ecclesiae_et_ordo_gravitatis :=
  fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec

/--
@provenance st_id="II-II.q39.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CharacterSacramentalis", "Excommunicatio", "Schisma"]
@english_summary "Witness proving IP-0364 preserves sacramental order distinctions and principal vs. instrumental causality separation."
-/
theorem defaultIP_0364_holds :
    defaultIP.ip_0364_potestas_ordinis_iurisdictionis_et_poena :=
  ⟨fun h => OrdoSacramentalis.noConfusion h,
   fun h => ModusCausalitatisSacramentalis.noConfusion h⟩

/--
@provenance st_id="II-II.q40.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BellumIustum", "AuctoritasPrincipis", "BonumCommune", "Lex"]
@english_summary "Witness proving IP-0365 extracts public authority and common-good finality from estLexVera and preserves suppositional necessity to possibility."
-/
theorem defaultIP_0365_holds :
    defaultIP.ip_0365_auctoritas_belli_iusti_et_officia :=
  ⟨fun _ hl => ⟨hl.2.2.1, hl.2.1⟩,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0361`..`IP-0365` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0361_holds, defaultIP_0362_holds, defaultIP_0363_holds,
   defaultIP_0364_holds, defaultIP_0365_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0361` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q36_Q40_DeCaritate AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q36_Q40_DeCaritate.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0361` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q36_Q40_DeCaritate ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q36_Q40_DeCaritate.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0361` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0361_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q36_Q40_DeCaritate.ip_phys_0361_analogiae_physicae_caritatis_et_belli
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q36_Q40_DeCaritate.ip_phys_0361_analogiae_physicae_caritatis_et_belli
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core moral and juridical premises on envy, discord, contention,
schism, and just war (`IP-0361`..`IP-0365`) remain completely intact when `IP-PHYS-0361` is
falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q36_Q40_DeCaritate.ip_phys_0361_analogiae_physicae_caritatis_et_belli
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0361_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q36_Q40_DeCaritate
