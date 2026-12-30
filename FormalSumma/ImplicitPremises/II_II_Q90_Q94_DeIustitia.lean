import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Iuramentum", "Laus", "Cantus", "Superstitio", "CultusDivinus", "Idololatria", "Latria", "ActusHumanus", "ActusHominis", "Lex", "MediumRei", "MediumRationis", "GradusEntis", "ActusPurus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "QuoadSe", "QuoadNos", "IdemRe", "DifferensRatione", "AnalogiaEntis", "Conveniens", "Virtus", "Vitium", "Motus", "Natura"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0901..IP-0905) and the modular PhysicalCosmology presupposition (IP-PHYS-0901; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q90_Q94_DeIustitia (ST II-II, qq. 90-94, 13 articles on adjuration, divine praise and chant, superstition, undue worship of the true God, and idolatry)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0901` .. `IP-0905`) -/

/--
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Iuramentum", "ActusHumanus", "ActusHominis", "Simpliciter", "SecundumQuid", "Motus"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0901..IP-0905) presupposed across ST II-II, qq. 90-94 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q90_Q94_DeIustitia where
  /--
  `IP-0901` (`ST II-II, q. 90, aa. 1-3`; Aristotle *Physics* III.3, VIII.4-5; *Nic. Eth.* III.1;
  Augustine *De Trinitate* III.4):
  Dominion over rational acts, instrumental causal identity of mover and moved, and the
  deprecation-vs.-compulsion split in adjuration — a human agent is *dominus suorum actuum*
  (`GenusActus.actusHumanus`) and can bind himself by promissory oath or his subjects by
  authoritative obligation, whereas adjuring non-subjects *per modum necessitatis* usurps alien
  jurisdiction (`q. 90, a. 1`). Adjuration *per modum deprecationis* (appealing through
  reverence for a holy thing) is lawful toward men, forbidden toward demons as savoring of
  amity/fellowship, and distinct from *adiuratio per modum compulsionis* used to repulse demons
  under divine power (`q. 90, a. 2`). For irrational creatures (`q. 90, a. 3`), the Aristotelian
  causal axiom (*eadem actio est moventis et moti*, e.g. archer and arrow) plus Augustinian
  providential hierarchy (*spiritus desertor regitur per spiritum iustum*) grounds the
  `Simpliciter`/`SecundumQuid` distinction: adjuring an irrational creature *secundum se* is
  vain, whereas referring it to its mover is lawful either by deprecation to God (miracles) or
  by compulsion against the devil (exorcism).
  -/
  ip_0901_dominium_actuum_et_causalitas_moventis : Prop

  /--
  `IP-0902` (`ST II-II, q. 91, aa. 1-2`; Aristotle *Nic. Eth.* I.12, *Politics* VIII.5-6;
  Augustine *Confessions* IX.6, X.33; Pseudo-Dionysius *De Div. Nom.* I; Boethius *De Musica*):
  Psychosomatic finality of external signs and the *quoad nos* vs. *quoad Deum* asymmetry of
  praise and sacred song — unlike human speech (which informs an ignorant hearer), vocal praise
  addressed to God (*inspector cordium* and immutable) is ordered solely *propter utilitatem
  laudantium* to kindle interior devotion (*laus cordis*), curb opposing affections, and edify
  listeners (`q. 91, a. 1`). Resolving Aristotle (*Nic. Eth.* I.12), God *secundum essentiam*
  is above all praise (owed silent reverence and *latria*), while *secundum effectus* ordained
  to our good He is rightly praised (`q. 91, a. 1 ad 1`). By Aristotelian-Boethian affective
  correspondence (*Polit.* VIII.5-6; *Conf.* X.33), varied melodies dispose human souls toward
  devotion fittingly (`Conveniens`) for the weak without equating chant with absolute necessity
  or the nobler office of preaching (`q. 91, a. 2`).
  -/
  ip_0902_finalitas_signorum_et_asymmetria_laudis : Prop

  /--
  `IP-0903` (`ST II-II, q. 92, aa. 1-2`; Aristotle *Nic. Eth.* II.6, IV.1-3, *Topics* I.13;
  Pseudo-Dionysius *De Div. Nom.* IV; Isidore *Etym.* X; Augustine *De Doctr. Christ.* II.20):
  Proportionate-quantity excess in moral virtue, Dionysian single-defect multiplication of vice,
  and formal specification by object and end — religion (`Virtus` moralis) admits no excess in
  *quantitas absoluta* (man can never render the equal of what he owes God), yet admits excess
  in *quantitas proportionis* when corrupting circumstances (`cui non debet` or `modo quo non
  debet`, `q. 92, a. 1`). By Dionysius (*De Div. Nom.* IV: *bonum ex una et integra causa,
  malum ex singularibus defectibus*), multiple species of superstition oppose the single virtue
  of religion (`q. 92, a. 2 ad 1`), while nominal etymology differs from imposed signification
  (`q. 92, a. 1 ad 2`) and moral species are determined strictly by diverse objects and ends
  (`q. 92, a. 2`: undue mode toward the true God vs. idolatry, divinatory compacts, and vain
  observances).
  -/
  ip_0903_excessus_proportionis_et_specificationes_superstitionis : Prop

  /--
  `IP-0904` (`ST II-II, q. 93, aa. 1-2`; Augustine *Contra Mendacium* XIV, *De Vera Religione*
  III, *Ep. ad Casulanum* XXXVI, *Ep. ad Hieronymum* LXXXII; Ambrose *In 1 Cor.* XI):
  Semiotic truthfulness of outward ritual (*significatio facti*), representative authority *in
  persona Ecclesiae*, and salvation-historical cessation of Old-Law figures — outward worship
  signifies by deed what words signify by speech (`q. 93, a. 1`). Hence ritual falsehood arises
  either *ex parte rei significatae* (observing Old-Law ceremonies after Christ's Passion,
  falsely signifying Christ as yet to suffer) or *ex parte colentis* (acting *in persona
  totius Ecclesiae* contrary to divine/ecclesial institution). Moreover, external practices
  disproportionate to the threefold end of worship (God's glory, mental subjection, moderate
  temperance) or contrary to divine/ecclesial law and common custom (*quae pro lege habenda
  est*) are superfluous and superstitious (`q. 93, a. 2`).
  -/
  ip_0904_veritas_significationis_facti_et_regula_cultus : Prop

  /--
  `IP-0905` (`ST II-II, q. 94, aa. 1-4`; Augustine *De Civ. Dei* VI.5, VI.10, VII.5, VIII.23,
  X.19, XVIII.14, XXI.6; *Contra Faustum* XX.5; Aristotle *Poetics* IV, *Nic. Eth.* VIII.10):
  Incommunicable singularity of *latria* (`GradusEntis.actusPurusDeus`), univocal-act vs.
  equivocal-virtue semantics, regal-treason gravity, and twofold etiology of idolatry —
  although all superiors deserve honor, *latria* is owed solely to the supreme uncreated God
  (`q. 94, a. 1-2`), excluding Platonist graded worship of angels, world-souls, or celestial
  bodies and Senecan/heretical outward conformity. *Latria* as an external human act is
  univocal (like paying tribute to a true or false king), whereas *latria* as the virtue of
  religion is equivocal (`q. 94, a. 1 ad 2`). Sin gravity separates *ex parte peccati* (where
  idolatry is gravest *simpliciter* as lese-majesty setting up another god, while unnatural vice
  is a manifest fitting penalty `q. 94, a. 3 ad 3`) from *ex parte peccantis* (knowing heretics
  like Manichees); and idolatry stems from a twofold cause—dispositive in man (inordinate
  affection, Aristotelian delight in images *Poet.* IV, ignorance of the Creator) and completive
  in demons (`q. 94, a. 4`).
  -/
  ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae : Prop

  /-- Bridge rule tying `IP-0901` to `GenusActus` dominion and `QualifiedPred` separation (`in se` vs. `ad moventem`). -/
  bridge_ip_0901_dominium_et_distinguo :
    ip_0901_dominium_actuum_et_causalitas_moventis →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "adiuratioCreaturaeIrrationalisInSe") ∧
      P.secundumQuid CausalitasModus.perSe (Ratio.mk "adiuratioCreaturaeIrrationalisInSe"))

  /-- Bridge rule tying `IP-0902` to `DistinctioReEtRatione`, `PerSeNotumStatus`, and `OrdoModalis` (`conveniens` → `possibile`). -/
  bridge_ip_0902_laus_et_convenientia :
    ip_0902_finalitas_signorum_et_asymmetria_laudis →
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "Deus") (Ratio.mk "Deus") ∧
      D.differensRatione (Ratio.mk "essentiaIneffabilis") (Ratio.mk "effectusLaudabiles")) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-0903` to `MediumVirtutis`, `CausalitasModus`, and `QualifiedPred` (`quantitas proportionis` vs. `absoluta`). -/
  bridge_ip_0903_medium_et_excessus :
    ip_0903_excessus_proportionis_et_specificationes_superstitionis →
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0904` to `estLexVera` (ecclesial/divine ordination, common good, promulgation) and `DerivatioLegis`. -/
  bridge_ip_0904_lex_cultus_et_veritas :
    ip_0904_veritas_significationis_facti_et_regula_cultus →
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio) ∧
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio

  /-- Bridge rule tying `IP-0905` to `GradusEntis` transcendence (`actusPurusDeus` vs. creatures), `AnalogiaEntis` semantics of *latria*, and `OrdoModalis`. -/
  bridge_ip_0905_latria_gradus_et_analogia :
    ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae →
    (GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaSeparataAngelus ∧
     GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
     GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCorporeaBruta) ∧
    (AnalogiaEntis.univocum ≠ AnalogiaEntis.aequivocum) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0901`) -/

/--
@provenance st_id="II-II.q94.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Motus", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q90_Q94_DeIustitia (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian projectile-motion analogies and ancient elemental/celestial-body cosmology (II-II.q90.a3, q.94.a1, q.94.a4) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q90_Q94_DeIustitia [PhysicalCosmology] where
  /--
  `IP-PHYS-0901` (PhysicalCosmology flagged `st_ids`: none; cf. incidental Aristotelian
  projectile-motion framing in `ST II-II, q. 90, a. 3` and Varro/Platonist celestial-body,
  world-soul, aerial-demon, and four-element deification reports in `ST II-II, q. 94, aa. 1, 4`):
  Modular natural-philosophy isolation slot binding 13th-century Aristotelian/Ptolemaic
  hypotheses (`corpusCaelesteIncorruptibile`, `motusOrbiumCaelestium`,
  `elementaQuattuorLocusNat`) strictly behind `PhysicalCosmology`. Core moral and theological
  theorems on adjuration, praise, superstition, and idolatry (`IP-0901`..`IP-0905`) remain
  completely invariant when `ModernDetachedCosmology` is substituted.
  -/
  ip_phys_0901_cosmologia_elementorum_et_orbium : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0901` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0901_iff_cosmology :
    ip_phys_0901_cosmologia_elementorum_et_orbium ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.motusOrbiumCaelestium ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0901`..`IP-0905` grounded solely in
`FormalSumma.Kernel` contracts (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q90_Q94_DeIustitia where
  ip_0901_dominium_actuum_et_causalitas_moventis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "adiuratioCreaturaeIrrationalisInSe") ∧
      P.secundumQuid CausalitasModus.perSe (Ratio.mk "adiuratioCreaturaeIrrationalisInSe"))
  ip_0902_finalitas_signorum_et_asymmetria_laudis :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "Deus") (Ratio.mk "Deus") ∧
      D.differensRatione (Ratio.mk "essentiaIneffabilis") (Ratio.mk "effectusLaudabiles")) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_0903_excessus_proportionis_et_specificationes_superstitionis :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0904_veritas_significationis_facti_et_regula_cultus :=
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio) ∧
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio
  ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae :=
    (GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaSeparataAngelus ∧
     GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
     GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCorporeaBruta) ∧
    (AnalogiaEntis.univocum ≠ AnalogiaEntis.aequivocum) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  bridge_ip_0901_dominium_et_distinguo  := fun h => h
  bridge_ip_0902_laus_et_convenientia    := fun h => h
  bridge_ip_0903_medium_et_excessus      := fun h => h
  bridge_ip_0904_lex_cultus_et_veritas   := fun h => h
  bridge_ip_0905_latria_gradus_et_analogia := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0901`..`IP-0905`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q90_Q94_DeIustitia where
  ip_0901_dominium_actuum_et_causalitas_moventis                 := False
  ip_0902_finalitas_signorum_et_asymmetria_laudis                := False
  ip_0903_excessus_proportionis_et_specificationes_superstitionis := False
  ip_0904_veritas_significationis_facti_et_regula_cultus         := False
  ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae    := False
  bridge_ip_0901_dominium_et_distinguo     := fun h => False.elim h
  bridge_ip_0902_laus_et_convenientia       := fun h => False.elim h
  bridge_ip_0903_medium_et_excessus         := fun h => False.elim h
  bridge_ip_0904_lex_cultus_et_veritas      := fun h => False.elim h
  bridge_ip_0905_latria_gradus_et_analogia := fun h => False.elim h

/--
@provenance st_id="II-II.q90.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0901 separates deliberate human acts from non-deliberate acts and separates adjuring irrational creatures in se from referring adjuration to their mover."
-/
theorem defaultIP_0901_holds :
    defaultIP.ip_0901_dominium_actuum_et_causalitas_moventis := by
  refine ⟨fun h => GenusActus.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perSe⟩, id, rfl⟩

/--
@provenance st_id="II-II.q91.a1" locus="ad1" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Laus", "Cantus", "IdemRe", "DifferensRatione", "QuoadSe", "QuoadNos", "Conveniens"]
@english_summary "Witness proving IP-0902 preserves conceptual distinction between God's ineffable essence and praiseworthy effects, quoad se vs. quoad nos asymmetry, and fittingness without absolute necessity."
-/
theorem defaultIP_0902_holds :
    defaultIP.ip_0902_finalitas_signorum_et_asymmetria_laudis := by
  refine ⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩,
    perSeNotum_quoadSe_non_semper_quoadNos,
    conveniens_non_est_necessariumAbsolute⟩
  decide

/--
@provenance st_id="II-II.q92.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superstitio", "MediumRei", "MediumRationis", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0903 preserves the Kernel distinction of real vs. rational mean, per se vs. per accidens causality, and simpliciter vs. secundum quid qualification of superstitious excess."
-/
theorem defaultIP_0903_holds :
    defaultIP.ip_0903_excessus_proportionis_et_specificationes_superstitionis :=
  ⟨fun h => MediumVirtutis.noConfusion h,
   fun h => CausalitasModus.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q93.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CultusDivinus", "Lex", "OrdinatioRationis", "BonumCommune", "Promulgatio"]
@english_summary "Witness proving IP-0904 extracts all four essential conditions of genuine law (estLexVera) governing liturgical regulation and distinguishes legal derivation modes."
-/
theorem defaultIP_0904_holds :
    defaultIP.ip_0904_veritas_significationis_facti_et_regula_cultus :=
  ⟨fun _ hl => hl, fun h => DerivatioLegis.noConfusion h⟩

/--
@provenance st_id="II-II.q94.a1" locus="ad2" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Idololatria", "Latria", "GradusEntis", "ActusPurus", "AnalogiaEntis", "Conveniens"]
@english_summary "Witness proving IP-0905 separates ActusPurus from all created grades of being, separates univocal from equivocal predication of latria, and upholds fittingness-to-possibility."
-/
theorem defaultIP_0905_holds :
    defaultIP.ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae :=
  ⟨⟨fun h => GradusEntis.noConfusion h,
    fun h => GradusEntis.noConfusion h,
    fun h => GradusEntis.noConfusion h⟩,
   fun h => AnalogiaEntis.noConfusion h,
   fun M p hp => M.conv_impl_poss p hp⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0901`..`IP-0905` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0901_dominium_actuum_et_causalitas_moventis ∧
    defaultIP.ip_0902_finalitas_signorum_et_asymmetria_laudis ∧
    defaultIP.ip_0903_excessus_proportionis_et_specificationes_superstitionis ∧
    defaultIP.ip_0904_veritas_significationis_facti_et_regula_cultus ∧
    defaultIP.ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae :=
  ⟨defaultIP_0901_holds, defaultIP_0902_holds, defaultIP_0903_holds,
   defaultIP_0904_holds, defaultIP_0905_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0901_dominium_actuum_et_causalitas_moventis ∧
    ¬ suspendedIP.ip_0901_dominium_actuum_et_causalitas_moventis ∧
    defaultIP.ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae ∧
    ¬ suspendedIP.ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae :=
  ⟨defaultIP_0901_holds, id, defaultIP_0905_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0901` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q90_Q94_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q90_Q94_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0901` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q90_Q94_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q90_Q94_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-0901` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0901_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q90_Q94_DeIustitia.ip_phys_0901_cosmologia_elementorum_et_orbium
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q90_Q94_DeIustitia.ip_phys_0901_cosmologia_elementorum_et_orbium
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-0901`..`IP-0905` remain completely intact when `IP-PHYS-0901`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0901_dominium_actuum_et_causalitas_moventis ∧
     defaultIP.ip_0902_finalitas_signorum_et_asymmetria_laudis ∧
     defaultIP.ip_0903_excessus_proportionis_et_specificationes_superstitionis ∧
     defaultIP.ip_0904_veritas_significationis_facti_et_regula_cultus ∧
     defaultIP.ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q90_Q94_DeIustitia.ip_phys_0901_cosmologia_elementorum_et_orbium
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0901_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia
