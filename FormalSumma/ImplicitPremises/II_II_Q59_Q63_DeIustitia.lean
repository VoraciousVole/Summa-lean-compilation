import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "BonumCommune", "Ius", "IusNaturale", "IusPositivum", "Lex", "IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Simpliciter", "Voluntarium", "Participatio", "Consilium", "Consensus", "Virtus", "Habitus", "Accidens", "PerSe", "PerAccidens", "SecundumSe", "PeccatumMortale", "Determinatio"]
@english_summary "Isolated Scholastic, Aristotelian, and Patristic implicit bridge premises (IP-0591 through IP-0595) and PhysicalCosmology invariance interface (IP-PHYS-0591) for ST II-II qq. 59-63 (De Iustitia: Injustice, Judgment, Parts of Justice, Restitution, and Respect of Persons). No PhysicalCosmology articles are flagged in this cluster."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q59_Q63_DeIustitia

open FormalSumma.Kernel

/-- Unstated Scholastic, Aristotelian, and Patristic bridge premises supporting `ST II-II, qq. 59-63`.
    Each field isolates a single substantive presupposition as a `Prop` with a trackable `IP-*` ID
    so downstream adjudication can test theorems under or without each bridge premise. -/
structure ImplicitPremisesII_II_Q59_Q63_DeIustitia where
  /-- `IP-0591` (Aristotle, *Nicomachean Ethics* V.1, 1129a-1130a; `II-II.q59.a1`):
      Law ordered to the common good defines general (legal) justice, so transgression of
      law (*illegalitas*) is distinct *ratione* from particular injustice even when both
      coincide in the same external act. -/
  ip0591_illegalitas_bonum_commune : Prop

  /-- `IP-0592` (Aristotle, *Nicomachean Ethics* V.9, 1136a-b; `II-II.q59.a3`):
      *Volenti non fit iniuria*: formal suffering of injustice *simpliciter* requires
      contrariety to the sufferer's rational will; willingly endured harm counts as
      suffering injustice only *per accidens* or *secundum quid*. -/
  ip0592_volenti_non_fit_iniuria : Prop

  /-- `IP-0593` (Aristotle, *Nicomachean Ethics* V.10, 1137b; `II-II.q60.a5`):
      *Epikeia* (equity): because human written statutes are framed universally for what
      holds *ut in pluribus*, a valid positive law can fail in a particular case where
      natural right (`SpeciesIuris.iusNaturale`) must govern over the rigid letter. -/
  ip0593_epikeia_defectus_legis_universalis : Prop

  /-- `IP-0594` (Aristotle, *Nicomachean Ethics* V.3-5, 1131a-1133b; `II-II.q61.a1-a4`):
      External goods, burdens, and actions admit objective commensurability sufficient to
      establish `MediumVirtutis.mediumRei` under arithmetical equality in commutations and
      geometrical proportionality in distributions. -/
  ip0594_commensurabilitas_medii_rei : Prop

  /-- `IP-0595` (Augustine, *Epistula 153* ad Macedonium; `II-II.q62.a1-a2, a6, a8`):
      *Non remittitur peccatum nisi restituatur ablatum*: restitution presupposes stable
      moral *dominium* over external goods, so retaining another's unremitted property
      induces a suppositional necessity (`necessariumExSuppositione`) of restoration for
      salvation, rather than absolute necessity (since the owner may remit the debt). -/
  ip0595_restitutio_dominium_salus : Prop

  /-- Bridge rule tying `IP-0591` to `DistinctioReEtRatione` separating legal from particular injustice. -/
  bridge_ip0591_illegalitas :
    ip0591_illegalitas_bonum_commune →
    ∃ D : DistinctioReEtRatione Ratio,
      D.differensRatione (Ratio.mk "iniustitia legalis (illegalitas)") (Ratio.mk "iniustitia particularis")

  /-- Bridge rule tying `IP-0592` to `CausalitasModus` (*per se* vs. *per accidens*) and `QualifiedPred` for *volenti non fit iniuria*. -/
  bridge_ip0592_volenti :
    ip0592_volenti_non_fit_iniuria →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "patiIniustumVolens") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "patiNocumentumVolens"))

  /-- Bridge rule tying `IP-0593` to `SpeciesIuris` (`iusNaturale` vs. `iusPositivum`) and `DerivatioLegis` (*epikeia*). -/
  bridge_ip0593_epikeia :
    ip0593_epikeia_defectus_legis_universalis →
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio

  /-- Bridge rule tying `IP-0594` to `MediumVirtutis` (`mediumRei` vs. `mediumRationis`). -/
  bridge_ip0594_commensurabilitas :
    ip0594_commensurabilitas_medii_rei →
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis

  /-- Bridge rule tying `IP-0595` to `OrdoModalis` separation of suppositional vs. absolute necessity in restitution. -/
  bridge_ip0595_restitutio :
    ip0595_restitutio_dominium_salus →
    (∀ (O : OrdoModalis) (p : Prop), O.necessariumExSuppositione p → O.possibile p) ∧
    (∃ (O : OrdoModalis) (p : Prop), O.necessariumExSuppositione p ∧ ¬ O.necessariumAbsolute p)

/-- Physical-cosmology isolation structure for `ST II-II, qq. 59-63`.
    PhysicalCosmology flagged `st_id`s: none (0 of 26 articles). -/
structure PhysicalCosmologyPremisesII_II_Q59_Q63_DeIustitia [C : PhysicalCosmology] where
  /-- `IP-PHYS-0591`: No 13th-century Aristotelian/Ptolemaic cosmology hypothesis is required
      by `II-II, qq. 59-63`. Any moral or juridical proposition established for justice,
      judgment, proportionality, restitution, or respect of persons remains valid whether
      celestial incorruptibility or related physical hypotheses hold or fail. -/
  ip_phys_0591_invarians_cosmologia :
    ∀ (normaIustitiae : Prop),
      normaIustitiae →
      (C.corpusCaelesteIncorruptibile → normaIustitiae) ∧
      (¬ C.corpusCaelesteIncorruptibile → normaIustitiae) ∧
      (C.motusOrbiumCaelestium → normaIustitiae) ∧
      (¬ C.motusOrbiumCaelestium → normaIustitiae) ∧
      (C.elementaQuattuorLocusNat → normaIustitiae) ∧
      (¬ C.elementaQuattuorLocusNat → normaIustitiae)

/-- Constructive witness that `PhysicalCosmologyPremisesII_II_Q59_Q63_DeIustitia` holds
    under any `PhysicalCosmology` instance without relying on medieval physics. -/
theorem invarians_cosmologia_de_iustitia [C : PhysicalCosmology] :
    @PhysicalCosmologyPremisesII_II_Q59_Q63_DeIustitia C where
  ip_phys_0591_invarians_cosmologia := fun _ h =>
    ⟨fun _ => h, fun _ => h, fun _ => h, fun _ => h, fun _ => h, fun _ => h⟩

/-- Instantiation check under the historical 13th-century cosmology baseline (`IP-PHYS-0591`). -/
theorem witness_aristotelica :
    @PhysicalCosmologyPremisesII_II_Q59_Q63_DeIustitia AristotelianPtolemaicCosmology :=
  @invarians_cosmologia_de_iustitia AristotelianPtolemaicCosmology

/-- Instantiation check under the detached modern cosmology baseline (`IP-PHYS-0591`). -/
theorem witness_moderna :
    @PhysicalCosmologyPremisesII_II_Q59_Q63_DeIustitia ModernDetachedCosmology :=
  @invarians_cosmologia_de_iustitia ModernDetachedCosmology

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0592` .. `bridge_ip_0595`) -/

/-- Deductive bridge for `IP-0592`: *volenti non fit iniuria* denies suffering injustice `simpliciter` while distinguishing `perAccidens` (`≠ perSe`) harm (`distinguo_simpliciter_secundumQuid`). -/
theorem bridge_ip_0592_volenti_non_fit_iniuria_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesII_II_Q59_Q63_DeIustitia) (Q : QualifiedPred α Respectus)
    (x : α) (r : Respectus) (m : CausalitasModus)
    (hIP : P.ip0592_volenti_non_fit_iniuria)
    (hVol : P.ip0592_volenti_non_fit_iniuria →
      m = CausalitasModus.perAccidens ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    m ≠ CausalitasModus.perSe ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hVol hIP with ⟨hm, hNS, hSec⟩
  rw [hm]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

/-- Deductive bridge for `IP-0593`: *epikeia* corrects defective universal positive statutes (`iusPositivum`) by recourse to `iusNaturale` and separates `conclusioExPrincipiis` from `determinatio`. -/
theorem bridge_ip_0593_epikeia_ius_naturale
    (P : ImplicitPremisesII_II_Q59_Q63_DeIustitia) (sp : SpeciesIuris) (d : DerivatioLegis)
    (hIP : P.ip0593_epikeia_defectus_legis_universalis)
    (hEp : P.ip0593_epikeia_defectus_legis_universalis →
      sp = SpeciesIuris.iusNaturale ∧ d = DerivatioLegis.determinatio) :
    sp ≠ SpeciesIuris.iusPositivum ∧ d ≠ DerivatioLegis.conclusioExPrincipiis := by
  rcases hEp hIP with ⟨hsp, hd⟩
  rw [hsp, hd]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0595`: restitution according to `mediumRei` (`≠ mediumRationis`) holds by `necessariumExSuppositione` (`supp_impl_poss`) without collapsing into `necessariumAbsolute`. -/
theorem bridge_ip_0595_restitutio_necessitas_suppositionis
    (P : ImplicitPremisesII_II_Q59_Q63_DeIustitia) (M : OrdoModalis) (mv : MediumVirtutis) (rest : Prop)
    (hIP : P.ip0595_restitutio_dominium_salus)
    (hRes : P.ip0595_restitutio_dominium_salus →
      mv = MediumVirtutis.mediumRei ∧ M.necessariumExSuppositione rest ∧ ¬ M.necessariumAbsolute rest) :
    mv ≠ MediumVirtutis.mediumRationis ∧ M.possibile rest ∧ ¬ M.necessariumAbsolute rest := by
  rcases hRes hIP with ⟨hmv, hSupp, hNoAbs⟩
  rw [hmv]
  exact ⟨by decide, M.supp_impl_poss rest hSupp, hNoAbs⟩

end FormalSumma.ImplicitPremises.II_II_Q59_Q63_DeIustitia
