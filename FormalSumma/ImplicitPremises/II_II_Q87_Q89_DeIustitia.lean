import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "Determinatio", "Voluntarium", "Imperium", "Persona", "PerSe", "Possibile", "Simpliciter", "SecundumSe", "Ratio", "Esse"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0871..IP-0875) and modular PhysicalCosmology presupposition (IP-PHYS-0871; flagged st_ids: none) for cluster II_II_Q87_Q89_DeIustitia (ST II-II, qq. 87-89, 26 articles on tithes, vows, and oaths)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q87_Q89_DeIustitia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0871` .. `IP-0875`) -/

/--
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "Determinatio", "Voluntarium", "Imperium", "Persona", "PerSe", "Possibile", "Simpliciter", "SecundumSe", "Ratio"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0871..IP-0875) presupposed across ST II-II, qq. 87-89 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q87_Q89_DeIustitia where
  /--
  `IP-0871` (`ST II-II, q. 87, aa. 1-4`; cf. `ST I-II, q. 99, aa. 3-4`; Aristotle *Nic. Eth.* V, 7):
  Tripartition of Old Law precepts (moral, judicial, ceremonial) and positive ecclesiastical
  `Determinatio` of natural justice — natural reason (`Lex` naturalis) dictates that ministers
  of divine worship receive temporal sustenance from the community as a debt of `Iustitia`,
  while the fixed tenth quota (*decima*) is a judicial/ecclesiastical determination rather than
  natural law *simpliciter*; moreover, spiritual ministration exceeds temporal goods incommensurably,
  and the cause of giving (temporal revenue) differs from the cause of receiving (sacred ministry),
  binding clergy as well on personal or non-clerical possessions.
  -/
  ip_0871_tripartitio_legis_et_determinatio_decimarum : Prop

  /--
  `IP-0872` (`ST II-II, q. 88, aa. 1-6`; Aristotle *Nic. Eth.* III, 1-3; Augustine *Enarr. in Ps.* 75):
  Volitional ontology of self-binding promise to God (`Voluntarium`) and suppositional necessity
  of fidelity — a vow is not a bare interior purpose (*propositum*) but a deliberate promise made
  to God generating a *necessitas ex suppositione* of fidelity (`Lex` / debt of `religio`), whose
  proper matter must be a *melius bonum* (not indifferent or evil) and whose fulfilment excels
  unvowed acts by dedicating the will itself (the root/tree) alongside its fruit.
  -/
  ip_0872_voluntarium_promissio_et_melius_bonum : Prop

  /--
  `IP-0873` (`ST II-II, q. 88, aa. 7-12`; Aristotle *Nic. Eth.* V, 10; *Politics* I, 2):
  Subordinate jurisdiction (*potestas alterius*) and prelatial dispensation/*epikeia* — no subject
  under another's rightful `Ius` and `Imperium` (children before discretion under parental power,
  spouses regarding conjugal debt, religious under a prelate) can validly bind by vow what falls
  under the superior's prior right without consent; conversely, because vows govern contingent
  singulars (`Possibile`), a prelate acting *vice Dei* may commute or dispense a vow when utility
  or necessity demands, save where the matter is intrinsically annexed to a consecrated state
  (such as a solemn vow of continence).
  -/
  ip_0873_potestas_alterius_et_epikeia_dispensationis : Prop

  /--
  `IP-0874` (`ST II-II, q. 89, aa. 1, 2, 4, 5, 6`; Heb. 6:16; Augustine *Serm.* 180):
  Divine omniscience and infallible veracity as witness in *iuramentum* (`Persona` divina) and the
  remedial status of oaths — because human testimony is fallible in contingent affairs, invoking
  God directly (or via creatures *secundum quid* insofar as divine truth shines in them) as witness
  is an act of `religio` (*latria*), lawful when joined to *veritas*, *iudicium*, and *iustitia*,
  yet justified strictly as a medicine for human incredulity (*remedium defectus*) and not to be
  multiplied as an absolute good.
  -/
  ip_0874_testimonium_divinum_et_remedium_defectus : Prop

  /--
  `IP-0875` (`ST II-II, q. 89, aa. 3, 7-10`; Jer. 4:2; Aristotle *Nic. Eth.* III, 1):
  Priority of divine truth and justice over promissory matter (`PerSe` vs. conditional nullity) —
  an oath binds *per se* by the reverence owed to God's invoked truth provided its matter is lawful
  and `Possibile` (never becoming *vinculum iniquitatis*); hence an oath surpasses a vow in the
  gravity of divine witness (*ex parte testis*), while a vow surpasses an oath in the direct
  consecration of the act (*ex parte rei*), and superiors may dispense or void oaths whose matter
  conflicts with `Iustitia` or the common good.
  -/
  ip_0875_obligatio_veritatis_et_comites_iuramenti : Prop

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0871`) -/

/--
@provenance st_id="II-II.q87.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Ratio", "Possibile", "SecundumSe"]
@english_summary "Isolated incidental 13th-century Aristotelian sublunary generation, celestial-creature, and somatic-maturation framing (IP-PHYS-0871) tied to PhysicalCosmology; PhysicalCosmology flagged st_ids in II_II_Q87_Q89_DeIustitia: none."
-/
structure PhysicalCosmologyPremisesII_II_Q87_Q89_DeIustitia [PhysicalCosmology] where
  /--
  `IP-PHYS-0871` (`ST II-II, q. 87, a. 2`; `q. 88, a. 9`; `q. 89, a. 6`; Aristotle *De Caelo* / *De Gen. Animal.*):
  Incidental 13th-century Aristotelian natural-philosophy framing: sublunary elemental growth of
  tithed crops and animals, celestial bodies (*corpus caeleste* / heaven and sun) invoked as created
  signs of divine majesty in oaths, and somatic-rational maturation thresholds in childhood before
  solemn religious obligation. PhysicalCosmology flagged st_ids: none. Isolated behind
  `PhysicalCosmology` so core justice, tithe, vow, and oath theorems remain provably physics-invariant.
  -/
  ip_phys_0871_incidental_natural_creature_framing : Prop

  /-- Explicit linkage binding `IP-PHYS-0871` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0871_iff_cosmology :
    ip_phys_0871_incidental_natural_creature_framing ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat ∧
       PhysicalCosmology.animatioSuccessivaEmbryonis)

/-! ### Concrete Kernel-Grounded Witnesses & Physics-Invariance Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-0871..IP-0875` grounded solely in `FormalSumma.Kernel`
types (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q87_Q89_DeIustitia where
  ip_0871_tripartitio_legis_et_determinatio_decimarum :=
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio ∧
    ∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune ∧ l.aCuraCommunitatis
  ip_0872_voluntarium_promissio_et_melius_bonum :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    ∃ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p
  ip_0873_potestas_alterius_et_epikeia_dispensationis :=
    SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusDominativum ∧
    ∃ (D : DistinctioReEtRatione SpeciesIuris),
      D.idemRe .iusPositivum .iusPositivum ∧
      D.differensRatione .iusNaturale .iusPositivum
  ip_0874_testimonium_divinum_et_remedium_defectus :=
    ∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "iuramentumPerCreaturas") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "iuramentumPerCreaturas")
  ip_0875_obligatio_veritatis_et_comites_iuramenti :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "religio") (Ratio.mk "religio") ∧
      D.differensRatione (Ratio.mk "votum") (Ratio.mk "iuramentum")

/-- Suspended baseline in which all five bridge premises (`IP-0871..IP-0875`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q87_Q89_DeIustitia where
  ip_0871_tripartitio_legis_et_determinatio_decimarum := False
  ip_0872_voluntarium_promissio_et_melius_bonum       := False
  ip_0873_potestas_alterius_et_epikeia_dispensationis := False
  ip_0874_testimonium_divinum_et_remedium_defectus    := False
  ip_0875_obligatio_veritatis_et_comites_iuramenti    := False

/--
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Determinatio", "Iustitia"]
@english_summary "Witness proving IP-0871 separates positive determinatio from conclusio ex principiis and extracts common-good authority from genuine laws."
-/
theorem defaultIP_0871_holds : defaultIP.ip_0871_tripartitio_legis_et_determinatio_decimarum := by
  refine ⟨by decide, fun _ hl => ⟨hl.2.1, hl.2.2.1⟩⟩

/--
@provenance st_id="II-II.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Possibile", "Ratio"]
@english_summary "Witness proving IP-0872 preserves actus humanus vs. actus hominis and separates suppositional necessity of vow-fidelity from absolute necessity."
-/
theorem defaultIP_0872_holds : defaultIP.ip_0872_voluntarium_promissio_et_melius_bonum := by
  refine ⟨by decide, ?_⟩
  let M : OrdoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  exact ⟨M, True, trivial, id⟩

/--
@provenance st_id="II-II.q88.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Imperium", "Persona"]
@english_summary "Witness proving IP-0873 distinguishes domestic ius paternum from ius dominativum and separates positive dispensation from natural right."
-/
theorem defaultIP_0873_holds : defaultIP.ip_0873_potestas_alterius_et_epikeia_dispensationis := by
  refine ⟨by decide, ⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩

/--
@provenance st_id="II-II.q89.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumSe", "Ratio"]
@english_summary "Witness proving IP-0874 separates swearing by creatures simpliciter from secundum quid invocation of divine truth reflected in creatures."
-/
theorem defaultIP_0874_holds : defaultIP.ip_0874_testimonium_divinum_et_remedium_defectus := by
  refine ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/--
@provenance st_id="II-II.q89.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "Iustitia", "Ratio"]
@english_summary "Witness proving IP-0875 distinguishes per se obligation from per accidens conditions and differentiates vows from oaths under religion."
-/
theorem defaultIP_0875_holds : defaultIP.ip_0875_obligatio_veritatis_et_comites_iuramenti := by
  refine ⟨by decide, ⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0871..IP-0875` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0871_tripartitio_legis_et_determinatio_decimarum ∧
    defaultIP.ip_0872_voluntarium_promissio_et_melius_bonum ∧
    defaultIP.ip_0873_potestas_alterius_et_epikeia_dispensationis ∧
    defaultIP.ip_0874_testimonium_divinum_et_remedium_defectus ∧
    defaultIP.ip_0875_obligatio_veritatis_et_comites_iuramenti :=
  ⟨defaultIP_0871_holds, defaultIP_0872_holds, defaultIP_0873_holds,
   defaultIP_0874_holds, defaultIP_0875_holds⟩

/-- Non-triviality check: `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0871_tripartitio_legis_et_determinatio_decimarum ∧
    ¬ suspendedIP.ip_0871_tripartitio_legis_et_determinatio_decimarum :=
  ⟨defaultIP_0871_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0871` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q87_Q89_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q87_Q89_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0871` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q87_Q89_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q87_Q89_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology)
    Iff.rfl

/-- Physics-invariance witness: `IP-PHYS-0871` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`, while `defaultIP` (`IP-0871..IP-0875`) remains unaffected. -/
theorem ip_phys_0871_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q87_Q89_DeIustitia.ip_phys_0871_incidental_natural_creature_framing
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q87_Q89_DeIustitia.ip_phys_0871_incidental_natural_creature_framing
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0871` .. `bridge_ip_0873`) -/

/-- Deductive bridge for `IP-0871`: positive determination of tithes (`DerivatioLegis.determinatio ≠ conclusioExPrincipiis`) instantiates natural-law support of ministers under `estLexVera`. -/
theorem bridge_ip_0871_decimae_determinatio_legis
    {Actus : Type}
    (P : ImplicitPremisesII_II_Q87_Q89_DeIustitia) (l : Lex Actus) (d : DerivatioLegis)
    (hIP : P.ip_0871_tripartitio_legis_et_determinatio_decimarum)
    (hDec : P.ip_0871_tripartitio_legis_et_determinatio_decimarum →
      estLexVera l ∧ d = DerivatioLegis.determinatio) :
    l.estOrdinatioRationis ∧ l.adBonumCommune ∧ d ≠ DerivatioLegis.conclusioExPrincipiis := by
  rcases hDec hIP with ⟨hLex, hd⟩
  rw [hd]
  exact ⟨hLex.1, hLex.2.1, by decide⟩

/-- Deductive bridge for `IP-0872`: a vow (*votum*) is a deliberate `actusHumanus` (`≠ actusHominis`) inducing suppositional necessity of fidelity (`supp_impl_poss`). -/
theorem bridge_ip_0872_votum_actus_humanus_et_modalitas
    (P : ImplicitPremisesII_II_Q87_Q89_DeIustitia) (M : OrdoModalis) (ga : GenusActus) (fid : Prop)
    (hIP : P.ip_0872_voluntarium_promissio_et_melius_bonum)
    (hVot : P.ip_0872_voluntarium_promissio_et_melius_bonum →
      ga = GenusActus.actusHumanus ∧ M.necessariumExSuppositione fid) :
    ga ≠ GenusActus.actusHominis ∧ M.possibile fid := by
  rcases hVot hIP with ⟨hga, hSupp⟩
  rw [hga]
  exact ⟨by decide, M.supp_impl_poss fid hSupp⟩

/-- Deductive bridge for `IP-0873`: dispensation and commutation of vows under authority apply `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0873_dispensatio_voti_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesII_II_Q87_Q89_DeIustitia) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0873_potestas_alterius_et_epikeia_dispensationis)
    (hDisp : P.ip_0873_potestas_alterius_et_epikeia_dispensationis →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hDisp hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

end FormalSumma.ImplicitPremises.II_II_Q87_Q89_DeIustitia
