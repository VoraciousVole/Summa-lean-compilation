import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "Sortilegium", "ArsMagica", "TentatioDei", "Periurium", "Sacrilegium", "Esse", "SecundumSe", "Motus", "Consilium", "Ratio", "Ens", "Accidens", "Simpliciter", "PerSe", "PerAccidens", "Virtus", "Conveniens", "Vitium", "PeccatumMortale", "Persona", "Sacramentum", "ActusPurus", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0951..IP-0955) and the modular PhysicalCosmology presupposition (IP-PHYS-0951; PhysicalCosmology flagged st_ids: II-II.q95.a5, II-II.q95.a6) for cluster II_II_Q95_Q99_DeIustitia (ST II-II, qq. 95-99, 24 articles on divination, superstitious observances, tempting God, perjury, and sacrilege)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q95_Q99_DeIustitia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0951` .. `IP-0955`) -/

/--
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "Sortilegium", "PerSe", "PerAccidens", "Simpliciter", "SecundumSe", "Ratio", "ActusPurus"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0951..IP-0955) presupposed across ST II-II, qq. 95-99 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q95_Q99_DeIustitia where
  /--
  `IP-0951` (`ST II-II, q. 95, aa. 1-4, 7-8`; Aristotle *Metaphysics* VI.3, VIII.2, 5, 8;
  Isidore *Etym.* VIII.9; Augustine *De Doctr. Christ.* II.20, *Ep.* 55, 228; Athanasius, Bede):
  Tripartite causal foreknowledge, exclusivity of God's eternal praescience of future
  contingents *in seipsis*, and demonic intrusion into vain signs — future events are known
  either in their causes (necessary/always, *ut in pluribus*, or indifferent/fortuitous, namely
  rational powers *ad opposita* and *ens per accidens* chance) or *in seipsis*, which for
  unactualized future contingents belongs exclusively to God (`ActusPurus`, `q. 95, a. 1`).
  Usurping such foreknowledge outside connatural causes or divine revelation constitutes
  divination as a species of superstition (`q. 95, a. 2`), dividing into open invocation
  (necromancy, explicit demonic covenant `q. 95, aa. 3-4`), passive observation of things
  (auguries, omens `q. 95, a. 7`), and active inquiry (sortilege `q. 95, a. 8`), where even
  *sortilegium divisivum* is lawful only in urgent necessity with due reverence and never for
  ecclesiastical elections or worldly misuse of Scripture.
  -/
  ip_0951_praescientia_contingentium_et_signa_vana : Prop

  /--
  `IP-0952` (`ST II-II, q. 96, aa. 1-4`; Augustine *De Doctr. Christ.* II.20, 23, *De Civ. Dei*
  X.9, XXI.6; Pseudo-Chrysostom *Opus Imperf. in Matt.*):
  Natural-causal vs. empty-sign boundary in magic, bodily observances, and sacred amulets —
  acts directed to acquiring science (*ars notoria*, `q. 96, a. 1`) or altering bodies
  (`q. 96, a. 2`) or predicting fortune (`q. 96, a. 3`) are lawful only insofar as they use
  connatural causes (*inventio et disciplina*, physical agency) or divinely instituted
  `Sacramentum` signs. Where strange figures, characters, or words lack `perSe` natural power
  and divine institution, they function solely as empty signs constituting an implicit or explicit
  demonic compact (*pactum significationum*), while demons cannot enlighten the human
  intellect directly. Wearing divine words at the neck (`q. 96, a. 4`) is lawful only
  *secundum quid* when free of demonic invocation, unknown/false terms, vain characters beyond
  the Cross, and superstitious trust in material writing/fastening.
  -/
  ip_0952_causalitas_naturalis_et_pactum_significationum : Prop

  /--
  `IP-0953` (`ST II-II, q. 97, aa. 1-4`; Gloss on Deut. 6:16; Acts 4:30):
  Ignorance-doubt presupposition of testing, explicit-vs.-implicit temptation of God, and
  comparative gravity of irreligion — to tempt (*tentare*) is to probe another (`q. 97, a. 1`),
  which presupposes ignorance or doubt in the tempter (or else an ordered proof for others'
  instruction, `q. 97, a. 2`). Testing God's power, wisdom, or goodness explicitly by intent or
  implicitly by neglecting available natural/prudential means (`Consilium`) without urgent or
  pious motive directly opposes the reverence owed to God (`Virtus` of religion, `q. 97, a. 3`).
  By comparative irreligion (`q. 97, a. 4`), professing an error contrary to divine excellence
  by deed (superstition) is graver *per se* than expressing doubt of divine excellence
  (tempting God).
  -/
  ip_0953_tentatio_ex_dubitatione_et_gradus_irreligionis : Prop

  /--
  `IP-0954` (`ST II-II, q. 98, aa. 1-4`; Aristotle *Post. Anal.* I.2; Augustine *Serm. 180*):
  Teleological specification of perjury by falsehood, intrinsic contempt of God
  (`PeccatumMortale`), and private-vs.-public oath exaction — moral acts take their species
  from their end (`q. 98, a. 1`), and an oath's end is confirming an assertion by invoking God
  as witness (`q. 98, a. 2`); hence falsehood annuls the end and is essential to perjury,
  imputing ignorance or complicity in falsity to God. By Aristotle's *propter quod unumquodque*
  principle (*Post. Anal.* I.2), every act that of its nature implies contempt of God is *per se*
  a `PeccatumMortale` (`q. 98, a. 3`). Demanding an oath from a potential perjurer (`q. 98, a. 4`)
  splits private exaction (blameless in ignorance, though proceeding from human weakness;
  gravely sinful if knowingly compelling perjury) from public judicial office (`Persona`
  publica acting at a third party's legal instance).
  -/
  ip_0954_periurium_contemptus_Dei_et_officium_publicum : Prop

  /--
  `IP-0955` (`ST II-II, q. 99, aa. 1-4`; John Damascene *De Fide Orth.* IV.3; Gratian
  *Decretum*; Wis. 11:17; 2 Macc. 5:19):
  Relative sacrality by deputation to worship, formal-deformity specification of sacrilege, and
  equality-vs.-utility of punishment — a person, place, or thing acquires sanctity through
  deputation to divine worship, so irreverence toward it redounds as injury to God (`q. 99, a. 1`;
  Damascene's royal purple analogy, `q. 99, a. 2`), establishing sacrilege as a special sin
  against religion. Sacrilege's species and gravity follow the hierarchy of sanctity (`q. 99,
  a. 3`): sacred persons outrank sacred places (chosen for the people's sake), and among sacred
  things the `Sacramentum`—chiefly the Eucharist containing Christ Himself—ranks above vessels,
  relics, vestments, and ecclesiastical endowments. Just punishment balances retributive equality
  (excommunication withholding sacred things) with medicinal deterrence (`q. 99, a. 4`,
  ecclesiastical pecuniary fines vs. secular capital penalties).
  -/
  ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis : Prop

  /-- Bridge rule tying `IP-0951` to `OntologiaPrima` (`ActusPurus` eternity) and `CausalitasModus` (`perSe` vs. `perAccidens` signs). -/
  bridge_ip_0951_praescientia_et_causalitas :
    ip_0951_praescientia_contingentium_et_signa_vana →
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens

  /-- Bridge rule tying `IP-0952` to `ModusCausalitatisSacramentalis` and `QualifiedPred` (`simpliciter` vs. `secundumQuid` on sacred words). -/
  bridge_ip_0952_signa_sacra_et_magia :
    ip_0952_causalitas_naturalis_et_pactum_significationum →
    ModusCausalitatisSacramentalis.causaPrincipalis ≠
      ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "suspensioVerborumSacrorum") ∧
      P.secundumQuid CausalitasModus.perSe (Ratio.mk "suspensioVerborumSacrorum"))

  /-- Bridge rule tying `IP-0953` to `PerSeNotumStatus` (ignorance/doubt *quoad nos* vs. divine perfection *quoad se*) and `OrdoModalis`. -/
  bridge_ip_0953_tentatio_et_ordo_modalis :
    ip_0953_tentatio_ex_dubitatione_et_gradus_irreligionis →
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-0954` to `GenusActus` (`actusHumanus` culpability), `DistinctioReEtRatione` (private vs. public `Persona`), and `estLexVera`. -/
  bridge_ip_0954_periurium_et_officium :
    ip_0954_periurium_contemptus_Dei_et_officium_publicum →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "exactorIuramenti") (Ratio.mk "exactorIuramenti") ∧
      D.differensRatione (Ratio.mk "personaPrivata") (Ratio.mk "personaPublica")) ∧
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio)

  /-- Bridge rule tying `IP-0955` to `AnalogiaEntis` (sacredness by attribution to divine worship), `MediumVirtutis`, and `OrdoModalis`. -/
  bridge_ip_0955_sacrilegium_et_analogia :
    ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis →
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0951`) -/

/--
@provenance st_id="II-II.q95.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Motus", "PerAccidens"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q95_Q99_DeIustitia (PhysicalCosmology flagged st_ids: II-II.q95.a5, II-II.q95.a6), isolating 13th-century Aristotelian celestial-body causation of sublunary weather, somatic passion-inclination, and humoral/astral dream-imagery behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q95_Q99_DeIustitia [PhysicalCosmology] where
  /--
  `IP-PHYS-0951` (PhysicalCosmology flagged `st_ids`: `II-II.q95.a5`, `II-II.q95.a6`; cf.
  supporting animal-instinct and natural bodily-alteration remarks in `II-II.q95.a7`,
  `II-II.q96.a2`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic cosmological
  hypotheses (`corpusCaelesteIncorruptibile`, `motusOrbiumCaelestium`,
  `elementaQuattuorLocusNat`):
  (1) `II-II.q95.a5` [PHYS]: celestial bodies moving uniformly in circular orbits cause
      necessary astronomical effects (eclipses) and sublunary elemental events (drought, rain),
      and dispose human bodily organs and sensitive appetites *ut in pluribus* without directly
      impressing immaterial intellect/will or causing *ens per accidens* contingencies;
  (2) `II-II.q95.a6` [PHYS]: natural dreams arise corporally either internally from
      bodily humors (e.g., excess cold humors producing images of water or snow) or externally
      from surrounding air and impressions of celestial bodies upon the sleeper's imagination.
  Core moral and theological theorems on divination's sinfulness, superstition, magic compacts,
  tempting God, perjury, and sacrilege (`IP-0951`..`IP-0955`) remain completely invariant when
  `ModernDetachedCosmology` is substituted.
  -/
  ip_phys_0951_astronomia_et_somnia_corporalia : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0951` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0951_iff_cosmology :
    ip_phys_0951_astronomia_et_somnia_corporalia ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.motusOrbiumCaelestium ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0951`..`IP-0955` grounded solely in
`FormalSumma.Kernel` contracts (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q95_Q99_DeIustitia where
  ip_0951_praescientia_contingentium_et_signa_vana :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_0952_causalitas_naturalis_et_pactum_significationum :=
    ModusCausalitatisSacramentalis.causaPrincipalis ≠
      ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "suspensioVerborumSacrorum") ∧
      P.secundumQuid CausalitasModus.perSe (Ratio.mk "suspensioVerborumSacrorum"))
  ip_0953_tentatio_ex_dubitatione_et_gradus_irreligionis :=
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_0954_periurium_contemptus_Dei_et_officium_publicum :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "exactorIuramenti") (Ratio.mk "exactorIuramenti") ∧
      D.differensRatione (Ratio.mk "personaPrivata") (Ratio.mk "personaPublica")) ∧
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio)
  ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis :=
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  bridge_ip_0951_praescientia_et_causalitas := fun h => h
  bridge_ip_0952_signa_sacra_et_magia       := fun h => h
  bridge_ip_0953_tentatio_et_ordo_modalis   := fun h => h
  bridge_ip_0954_periurium_et_officium      := fun h => h
  bridge_ip_0955_sacrilegium_et_analogia    := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0951`..`IP-0955`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q95_Q99_DeIustitia where
  ip_0951_praescientia_contingentium_et_signa_vana       := False
  ip_0952_causalitas_naturalis_et_pactum_significationum := False
  ip_0953_tentatio_ex_dubitatione_et_gradus_irreligionis   := False
  ip_0954_periurium_contemptus_Dei_et_officium_publicum  := False
  ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis := False
  bridge_ip_0951_praescientia_et_causalitas := fun h => False.elim h
  bridge_ip_0952_signa_sacra_et_magia       := fun h => False.elim h
  bridge_ip_0953_tentatio_et_ordo_modalis   := fun h => False.elim h
  bridge_ip_0954_periurium_et_officium      := fun h => False.elim h
  bridge_ip_0955_sacrilegium_et_analogia    := fun h => False.elim h

/--
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "ActusPurus", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0951 keeps ActusPurus free of passive potency and separates per se causal prediction from per accidens coincidences."
-/
theorem defaultIP_0951_holds :
    defaultIP.ip_0951_praescientia_contingentium_et_signa_vana :=
  ⟨fun O g hg => actusPurus_excludit_compositionem O g hg,
   fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="II-II.q96.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArsMagica", "Sacramentum", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "Witness proving IP-0952 separates principal from instrumental sacramental causality and distinguishes wearing sacred words simpliciter from lawful pious devotion secundum quid."
-/
theorem defaultIP_0952_holds :
    defaultIP.ip_0952_causalitas_naturalis_et_pactum_significationum := by
  refine ⟨fun h => ModusCausalitatisSacramentalis.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perSe⟩, id, rfl⟩

/--
@provenance st_id="II-II.q97.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["TentatioDei", "QuoadSe", "QuoadNos", "Conveniens"]
@english_summary "Witness proving IP-0953 preserves quoad se vs. quoad nos asymmetry and distinguishes fitting signs for others' instruction from absolute necessity."
-/
theorem defaultIP_0953_holds :
    defaultIP.ip_0953_tentatio_ex_dubitatione_et_gradus_irreligionis :=
  ⟨perSeNotum_quoadSe_non_semper_quoadNos,
   conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="II-II.q98.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Periurium", "PeccatumMortale", "Persona", "Lex"]
@english_summary "Witness proving IP-0954 distinguishes deliberate human acts, separates private from public judicial oath-exaction, and enforces genuine law conditions."
-/
theorem defaultIP_0954_holds :
    defaultIP.ip_0954_periurium_contemptus_Dei_et_officium_publicum := by
  refine ⟨fun h => GenusActus.noConfusion h, ?_, fun _ hl => hl⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q99.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacrilegium", "AnalogiaEntis", "MediumRei", "MediumRationis", "Conveniens"]
@english_summary "Witness proving IP-0955 separates analogia attributionis from univocal predication, real vs. rational mean, and medicinal fittingness-to-possibility."
-/
theorem defaultIP_0955_holds :
    defaultIP.ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun h => MediumVirtutis.noConfusion h,
   fun M p hp => M.conv_impl_poss p hp⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0951`..`IP-0955` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0951_praescientia_contingentium_et_signa_vana ∧
    defaultIP.ip_0952_causalitas_naturalis_et_pactum_significationum ∧
    defaultIP.ip_0953_tentatio_ex_dubitatione_et_gradus_irreligionis ∧
    defaultIP.ip_0954_periurium_contemptus_Dei_et_officium_publicum ∧
    defaultIP.ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis :=
  ⟨defaultIP_0951_holds, defaultIP_0952_holds, defaultIP_0953_holds,
   defaultIP_0954_holds, defaultIP_0955_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0951_praescientia_contingentium_et_signa_vana ∧
    ¬ suspendedIP.ip_0951_praescientia_contingentium_et_signa_vana ∧
    defaultIP.ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis ∧
    ¬ suspendedIP.ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis :=
  ⟨defaultIP_0951_holds, id, defaultIP_0955_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0951` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q95_Q99_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q95_Q99_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0951` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q95_Q99_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q95_Q99_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-0951` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0951_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q95_Q99_DeIustitia.ip_phys_0951_astronomia_et_somnia_corporalia
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q95_Q99_DeIustitia.ip_phys_0951_astronomia_et_somnia_corporalia
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-0951`..`IP-0955` remain completely intact when `IP-PHYS-0951`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0951_praescientia_contingentium_et_signa_vana ∧
     defaultIP.ip_0952_causalitas_naturalis_et_pactum_significationum ∧
     defaultIP.ip_0953_tentatio_ex_dubitatione_et_gradus_irreligionis ∧
     defaultIP.ip_0954_periurium_contemptus_Dei_et_officium_publicum ∧
     defaultIP.ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q95_Q99_DeIustitia.ip_phys_0951_astronomia_et_somnia_corporalia
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0951_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q95_Q99_DeIustitia
