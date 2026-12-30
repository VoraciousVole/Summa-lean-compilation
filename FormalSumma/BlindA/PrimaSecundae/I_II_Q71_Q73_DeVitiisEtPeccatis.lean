import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Essentia", "Virtus", "Vitium", "Natura", "Habitus", "Motus", "Possibile", "PeccatumMortale", "PeccatumVeniale", "Accidens", "PerSe", "PerAccidens", "Voluntarium", "Ratio", "ActusHumanus", "Lex", "LexAeterna", "Iustitia", "Intentio", "Substantia", "Simpliciter", "Circumstantia", "Persona"]
@english_summary "Blind specification of ST I-II qq. 71-73 (De vitiis et peccatis): nature of vice and sin, specific distinction of sins, and comparative gravity of sins, including non-bijective disputatio maps for I-II.q72.a2 and I-II.q72.a4."
-/

namespace FormalSumma.BlindA.I_II_Q71_Q73_DeVitiisEtPeccatis

open FormalSumma.Kernel

/-- Relation type connecting a `Responsio` to an `Obiectio` in a Scholastic *disputatio*. -/
inductive NexusDisputationis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Objections of `I-II.q72.a2` (four objections). -/
inductive ObiectioQ72A2 where
  | obj1
  | obj2
  | obj3
  | obj4
  deriving DecidableEq, Repr

/-- Replies of `I-II.q72.a2` (three explicit replies plus direct resolution inside the *respondeo*). -/
inductive ResponsioQ72A2 where
  | res1
  | res2
  | res3
  | inRespondeo
  deriving DecidableEq, Repr

/-- Explicit non-bijective *disputatio* map for `I-II.q72.a2`:
`RES_1->OBJ_1`, `DirectResp:OBJ_2`, `RES_2->OBJ_3`, `RES_3->OBJ_4`. -/
def disputatio_I_II_q72_a2 : ResponsioQ72A2 → ObiectioQ72A2 → Option NexusDisputationis
  | .res1, .obj1 => some .refutedPremise
  | .inRespondeo, .obj2 => some .directRespondeo
  | .res2, .obj3 => some .refutedPremise
  | .res3, .obj4 => some .refutedPremise
  | _, _ => none

/-- Objections of `I-II.q72.a4` (three objections). -/
inductive ObiectioQ72A4 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Replies of `I-II.q72.a4` (three replies with many-to-many coverage). -/
inductive ResponsioQ72A4 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Explicit non-bijective *disputatio* map for `I-II.q72.a4`:
`RES_1->OBJ_1,OBJ_2,OBJ_3`, `RES_2->OBJ_2`, `RES_3->OBJ_3`. -/
def disputatio_I_II_q72_a4 : ResponsioQ72A4 → ObiectioQ72A4 → Option NexusDisputationis
  | .res1, .obj1 => some .refutedPremise
  | .res1, .obj2 => some .refutedPremise
  | .res1, .obj3 => some .refutedPremise
  | .res2, .obj2 => some .refutedPremise
  | .res3, .obj3 => some .refutedPremise
  | _, _ => none

/-- Object pleasure distinguishing spiritual from carnal sins (`I-II.q72.a2`, `I-II.q73.a5`). -/
inductive GenusDelectationis where
  | spiritualis
  | carnalis
  deriving DecidableEq, Repr

/-- Threefold due order violated by sin (`I-II.q72.a4`). -/
inductive OrdoPeccati where
  | inDeum
  | inSeipsum
  | inProximum
  deriving DecidableEq, Repr

/-- Debt-of-punishment division between mortal and venial sin (`I-II.q72.a5`). -/
inductive GenusReatus where
  | peccatumMortale
  | peccatumVeniale
  deriving DecidableEq, Repr

/-- Progression stages of sin: thought, word, and deed (`I-II.q72.a7`). -/
inductive GradusProcessusPeccati where
  | cogitatio
  | locutio
  | opus
  deriving DecidableEq, Repr

/-- Intrinsic voluntary source of sin (`I-II.q73.a6`). -/
inductive CausaPeccati where
  | exIgnorantia
  | exInfirmitate
  | exCertaMalitia
  deriving DecidableEq, Repr

/-- Threefold relation of harm (`nocumentum`) to sin (`I-II.q73.a8`). -/
inductive RelatioNocumenti where
  | praevisumEtIntentum
  | praevisumNonIntentum
  | necPraevisumNecIntentum
  deriving DecidableEq, Repr

/-- Origin mode of a virtuous habit (`I-II.q71.a4`). -/
inductive ModusHabitus where
  | acquisitus
  | infusus
  deriving DecidableEq, Repr

/-- Broad ordering of virtues by dignity (`I-II.q73.a4`). -/
inductive GenusVirtutis where
  | theologica
  | moralisIntellectualis
  deriving DecidableEq, Repr

/-- Contrary ways of departing from the mean of reason (`I-II.q72.a8`). -/
inductive DeviatioAMedio where
  | abundantia
  | defectus
  deriving DecidableEq, Repr

/-- Respects comparing vice (habit) and vicious act (`I-II.q71.a3`). -/
inductive RespectusPeioris where
  | inActuEtPerfectione
  | inPermanentiDispositione
  | inInclinationeAdMalum
  deriving DecidableEq, Repr

/-- Respects of human nature (`I-II.q71.a2`). -/
inductive RespectusNaturae where
  | naturaRationalis
  | naturaSensitivaParticularis
  deriving DecidableEq, Repr

/-- Respects of compatibility between sin and virtue (`I-II.q71.a4`). -/
inductive RespectusCompatibilitatis where
  | secundumHabitum
  | secundumActum
  deriving DecidableEq, Repr

/-- Material versus formal respect in species comparison (`I-II.q72.a6`). -/
inductive RespectusMaterialisFormalis where
  | materialiter
  | formaliter
  deriving DecidableEq, Repr

/-- Respects comparing spiritual and carnal sins (`I-II.q73.a5`). -/
inductive RespectusGravitatis where
  | culpa
  | turpitudo
  deriving DecidableEq, Repr

/-- Respects regarding deliberation in the sinning person (`I-II.q73.a10`). -/
inductive RespectusDeliberationis where
  | exDeliberatione
  | exSubreptionePassionis
  deriving DecidableEq, Repr

/-- Direct versus indirect aggravation by harm (`I-II.q73.a8`). -/
inductive RespectusNocumenti where
  | directe
  | indirecte
  deriving DecidableEq, Repr

/-- Four Aristotelian causal genera (`I-II.q72.a3`). -/
inductive GenusCausaAristotelica where
  | materialis
  | formalis
  | efficiens
  | finalis
  deriving DecidableEq, Repr

/-- Material act modes named in Augustine's definition (`I-II.q71.a6`). -/
inductive FormaActusPeccati where
  | dictum
  | factum
  | concupitum
  deriving DecidableEq, Repr

/-- Positive commission versus omission (`I-II.q72.a6`). -/
inductive ModalitasActus where
  | commissio
  | omissio
  deriving DecidableEq, Repr

/-- Ways in which a circumstance aggravates a sin (`I-II.q73.a7`). -/
inductive ModusCircumstantiaeAggravantis where
  | mutatSpeciem
  | multiplicatEandemSpeciem
  | augetDeordinationem
  deriving DecidableEq, Repr

/-- Domain signature for `ST I-II, qq. 71-73` (*De vitiis et peccatis*).
Uses pure typed predicates and Kernel abstractions with no proof fields. -/
structure SpecI_II_Q71_Q73_DeVitiisEtPeccatis (U : Type) where
  ordoModalis                         : OrdoModalis
  lexAeterna                          : Lex U
  naturaHumana                        : Natura U
  ratioRecta                          : Ratio
  substantia                          : U → Prop
  accidens                            : U → Prop
  esse                                : U → Esse U
  essentia                            : U → Essentia U
  habitus                             : U → Prop
  modusHabitus                        : U → ModusHabitus
  virtus                              : U → Prop
  vitium                              : U → Prop
  genusVirtutis                       : U → GenusVirtutis
  dignitasVirtutis                    : U → Nat
  iustitia                            : U → Prop
  actus                               : U → Prop
  genusActus                          : U → GenusActus
  formaActus                          : U → FormaActusPeccati
  modalitasActus                      : U → ModalitasActus
  peccatum                            : U → Prop
  actusVirtutis                       : U → Prop
  actusInteriorVoluntatis             : U → Prop
  voluntarium                         : U → Prop
  intentio                            : U → U → Prop
  contraRationem                      : U → Prop
  secundumModumNaturae                : U → Prop
  bonaDispositio                      : U → Prop
  malaDispositio                      : U → Prop
  contrarium                          : U → U → Prop
  contrariumSecundumBonumEtMalum      : U → U → Prop
  contraNaturamPred                   : QualifiedPred U RespectusNaturae
  peius                               : U → U → Prop
  peiusPred                           : QualifiedPred (U × U) RespectusPeioris
  simulInSubiecto                     : U → U → Prop
  simulInSubiectoPred                 : QualifiedPred (U × U) RespectusCompatibilitatis
  exigitActumVoluntarium              : U → Prop
  actusPraecedensVoluntarius          : U → U → Prop
  estDefinitioConveniens              : (U → Prop) → Prop
  definitioAugustini                  : U → Prop
  obiectum                            : U → U
  ratioObiecti                        : U → Ratio
  speciesMoralis                      : U → Ratio
  delectatioObiecti                   : U → GenusDelectationis
  peccatumSpirituale                  : U → Prop
  peccatumCarnale                     : U → Prop
  causaAristotelica                   : U → U → GenusCausaAristotelica
  modusCausalitatisSpeciei            : GenusCausaAristotelica → CausalitasModus
  finis                               : U → U
  distinguunturSpecie                 : U → U → Prop
  ordoPeccati                         : U → OrdoPeccati
  contraDeumCommuniter                : U → Prop
  divisioConveniensDelectatio         : Prop
  divisioConveniensOrdo               : Prop
  divisioConveniensProcessus          : Prop
  genusReatus                         : U → GenusReatus
  avertitAFinisUltimo                 : U → Prop
  reparabilis                         : U → Prop
  reatusDiversificatGenus             : U → U → Prop
  commissioEtOmissioPred              : QualifiedPred (U × U) RespectusMaterialisFormalis
  gradusProcessus                     : U → GradusProcessusPeccati
  estEiusdemSpecieiGradus             : U → U → Prop
  deviatioAMedio                      : U → DeviatioAMedio
  motus                               : U → Ratio
  circumstantia                       : U → Prop
  estInCondicioneObiecti              : U → U → Prop
  additSpecialemRepugnantiamRationi   : U → U → Prop
  circumstantiaDiversificatSpeciem    : U → U → U → Prop
  connexum                            : U → U → Prop
  bonumCommutabile                    : U → U
  separatACaritate                    : U → Prop
  gravior                             : U → U → Prop
  gravitas                            : U → Nat
  dignitasObiecti                     : U → Nat
  opponiturDirecte                    : U → U → Prop
  ceterisParibus                      : U → U → Prop
  gravitasEtTurpitudoCarnalis         : QualifiedPred (U × U) RespectusGravitatis
  causaPeccati                        : U → CausaPeccati
  gradusVoluntarii                    : U → Nat
  modusAggravandi                     : U → U → ModusCircumstantiaeAggravantis
  aggravat                            : U → U → Prop
  nocumentum                          : U → Prop
  relatioNocumenti                    : U → U → RelatioNocumenti
  sequiturPerSe                       : U → U → Prop
  aggravatNocumentumPred              : QualifiedPred (U × U) RespectusNocumenti
  persona                             : U → Prop
  personaInQuamPeccatur               : U → U
  personaPeccans                      : U → U
  dignitasPersonae                    : U → Nat
  exDeliberatione                     : U → Prop
  aggravatPersonaPeccansPred          : QualifiedPred (U × U) RespectusDeliberationis
  objQ72A2Refuted                     : ObiectioQ72A2 → Prop
  objQ72A2InRespondeo                 : ObiectioQ72A2 → Prop
  objQ72A4RefutedBy                   : ResponsioQ72A4 → ObiectioQ72A4 → Prop

/-! ## Quaestio 71: De vitiis et peccatis secundum seipsa -/

/--
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Virtus", "Habitus", "Essentia", "Natura", "Peccatum", "Ratio", "BonaDispositio", "MalaDispositio"]
@english_summary "Vice is directly contrary to virtue in the line of goodness and malice of disposition according to the mode of nature and reason, while sin as an inordinate act is contrary to a virtuous act."
-/
def thesis_I_II_q71_a1 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ v w : U, S.vitium v → S.virtus w →
    S.habitus v ∧ S.habitus w ∧
    S.malaDispositio v ∧ S.bonaDispositio w ∧
    S.contraRationem v ∧ S.secundumModumNaturae w ∧
    (S.contrarium v w → S.contrariumSecundumBonumEtMalum v w)) ∧
  (∀ s a : U, S.peccatum s → S.actusVirtutis a →
    S.actus s ∧ S.actus a ∧ S.contraRationem s ∧ ¬ S.contraRationem a)

/--
@provenance st_id="I-II.q71.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Natura", "Ratio", "Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "Vice is simpliciter contrary to human rational nature because it opposes the order of reason, though secundum quid it may agree with a particular sensitive appetite or individual disposition."
-/
def thesis_I_II_q71_a2 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ v : U, S.vitium v →
    S.contraRationem v ∧
    S.contraNaturamPred.simpliciter v ∧
    S.contraNaturamPred.secundumQuid RespectusNaturae.naturaRationalis v ∧
    (S.ordoModalis.possibile
      (¬ S.contraNaturamPred.secundumQuid RespectusNaturae.naturaSensitivaParticularis v)) ∧
    (∀ w : U, S.virtus w → S.secundumModumNaturae w)

/--
@provenance st_id="I-II.q71.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Habitus", "ActusHumanus", "Simpliciter", "SecundumQuid", "Peius"]
@english_summary "A vicious act (sin) is simpliciter worse than a vicious habit in respect of actual evil and perfection, whereas secundum quid the habit of vice is worse in permanence and inclination to repeated evil acts."
-/
def thesis_I_II_q71_a3 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ v a : U, S.vitium v → S.peccatum a → S.habitus v → S.actus a →
    S.peius a v ∧
    S.peiusPred.simpliciter (a, v) ∧
    S.peiusPred.secundumQuid RespectusPeioris.inActuEtPerfectione (a, v) ∧
    S.peiusPred.secundumQuid RespectusPeioris.inPermanentiDispositione (v, a) ∧
    S.peiusPred.secundumQuid RespectusPeioris.inInclinationeAdMalum (v, a)

/--
@provenance st_id="I-II.q71.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "PeccatumMortale", "PeccatumVeniale", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "A single act of sin cannot coexist with virtue in act, yet is compatible secundum habitum with acquired virtue; mortal sin destroys infused virtue while venial sin remains compatible with it."
-/
def thesis_I_II_q71_a4 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ s v : U, S.peccatum s → S.virtus v → S.habitus v →
    ¬ S.simulInSubiectoPred.secundumQuid RespectusCompatibilitatis.secundumActum (s, v) ∧
    (S.modusHabitus v = ModusHabitus.acquisitus →
      S.ordoModalis.possibile
        (S.simulInSubiectoPred.secundumQuid RespectusCompatibilitatis.secundumHabitum (s, v))) ∧
    (S.modusHabitus v = ModusHabitus.infusus →
      S.genusReatus s = GenusReatus.peccatumMortale →
        ¬ S.simulInSubiecto s v) ∧
    (S.modusHabitus v = ModusHabitus.infusus →
      S.genusReatus s = GenusReatus.peccatumVeniale →
        S.ordoModalis.possibile (S.simulInSubiecto s v))

/--
@provenance st_id="I-II.q71.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "ActusHumanus", "Voluntarium", "Omissio", "ActusInteriorVoluntatis"]
@english_summary "Every sin, including sins of omission, involves some voluntary act—either an interior or exterior concurrent act, or a preceding voluntary act rendering the omission imputable."
-/
def thesis_I_II_q71_a5 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ s : U, S.peccatum s →
    S.voluntarium s ∧
    S.exigitActumVoluntarium s ∧
    (S.modalitasActus s = ModalitasActus.commissio → S.actus s) ∧
    (S.modalitasActus s = ModalitasActus.omissio →
      (∃ a : U, S.actusInteriorVoluntatis a ∧ S.voluntarium a) ∨
      (∃ p : U, S.actusPraecedensVoluntarius p s ∧ S.actus p ∧ S.voluntarium p))

/--
@provenance st_id="I-II.q71.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexAeterna", "ActusHumanus", "Ratio", "Dictum", "Factum", "Concupitum"]
@english_summary "Sin is fittingly defined as a word, deed, or desire contrary to the eternal law, uniting its material human act (thought, word, or deed) and its formal inordination against the supreme rule of reason."
-/
def thesis_I_II_q71_a6 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  estLexVera S.lexAeterna ∧
  S.estDefinitioConveniens S.definitioAugustini ∧
  S.ordoModalis.conveniens (S.estDefinitioConveniens S.definitioAugustini) ∧
  (∀ s : U, S.peccatum s ↔
    S.definitioAugustini s ∧
    S.genusActus s = GenusActus.actusHumanus ∧
    (S.formaActus s = FormaActusPeccati.dictum ∨
      S.formaActus s = FormaActusPeccati.factum ∨
      S.formaActus s = FormaActusPeccati.concupitum) ∧
    ¬ S.lexAeterna.praecipit s ∧
    S.contraRationem s)

/-! ## Quaestio 72: De distinctione peccatorum -/

/--
@provenance st_id="I-II.q72.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "ActusHumanus", "Obiectum", "Ratio", "SpeciesMoralis"]
@english_summary "Sins are human acts deprived of due order and therefore differ specifically according to their formal moral objects as related to reason and the eternal law."
-/
def thesis_I_II_q72_a1 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ s1 s2 : U, S.peccatum s1 → S.peccatum s2 →
    (S.distinguunturSpecie s1 s2 ↔ S.ratioObiecti (S.obiectum s1) ≠ S.ratioObiecti (S.obiectum s2)) ∧
    (S.speciesMoralis s1 = S.speciesMoralis s2 ↔
      S.ratioObiecti (S.obiectum s1) = S.ratioObiecti (S.obiectum s2))

/--
@provenance st_id="I-II.q72.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumSpirituale", "PeccatumCarnale", "Obiectum", "Delectatio", "Ratio"]
@english_summary "Spiritual and carnal sins are fittingly distinguished by the object of inordinate delight (soul vs body), resolving OBJ_2 directly inside the respondeo while RES_1, RES_2, and RES_3 refute OBJ_1, OBJ_3, and OBJ_4."
-/
def thesis_I_II_q72_a2 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  S.divisioConveniensDelectatio ∧
  (∀ s : U, S.peccatum s →
    (S.peccatumSpirituale s ↔ S.delectatioObiecti (S.obiectum s) = GenusDelectationis.spiritualis) ∧
    (S.peccatumCarnale s ↔ S.delectatioObiecti (S.obiectum s) = GenusDelectationis.carnalis) ∧
    (S.peccatumSpirituale s ∨ S.peccatumCarnale s) ∧
    ¬ (S.peccatumSpirituale s ∧ S.peccatumCarnale s)) ∧
  (disputatio_I_II_q72_a2 ResponsioQ72A2.res1 ObiectioQ72A2.obj1 = some NexusDisputationis.refutedPremise ∧
    S.objQ72A2Refuted ObiectioQ72A2.obj1) ∧
  (disputatio_I_II_q72_a2 ResponsioQ72A2.inRespondeo ObiectioQ72A2.obj2 = some NexusDisputationis.directRespondeo ∧
    S.objQ72A2InRespondeo ObiectioQ72A2.obj2) ∧
  (disputatio_I_II_q72_a2 ResponsioQ72A2.res2 ObiectioQ72A2.obj3 = some NexusDisputationis.refutedPremise ∧
    S.objQ72A2Refuted ObiectioQ72A2.obj3) ∧
  (disputatio_I_II_q72_a2 ResponsioQ72A2.res3 ObiectioQ72A2.obj4 = some NexusDisputationis.refutedPremise ∧
    S.objQ72A2Refuted ObiectioQ72A2.obj4)

/--
@provenance st_id="I-II.q72.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Causa", "PerSe", "PerAccidens", "Finis", "Obiectum", "SpeciesMoralis"]
@english_summary "Among the four causes, formal and final causes distinguish sins per se in species because the intended end specifies the interior act of the will, whereas extrinsic efficient and remote material causes operate only per accidens."
-/
def thesis_I_II_q72_a3 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  S.modusCausalitatisSpeciei GenusCausaAristotelica.formalis = CausalitasModus.perSe ∧
  S.modusCausalitatisSpeciei GenusCausaAristotelica.finalis = CausalitasModus.perSe ∧
  S.modusCausalitatisSpeciei GenusCausaAristotelica.efficiens = CausalitasModus.perAccidens ∧
  S.modusCausalitatisSpeciei GenusCausaAristotelica.materialis = CausalitasModus.perAccidens ∧
  (∀ s1 s2 : U, S.peccatum s1 → S.peccatum s2 →
    S.finis s1 ≠ S.finis s2 →
    S.causaAristotelica (S.finis s1) s1 = GenusCausaAristotelica.finalis →
    S.ratioObiecti (S.finis s1) ≠ S.ratioObiecti (S.finis s2) →
    S.distinguunturSpecie s1 s2)

/--
@provenance st_id="I-II.q72.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "LexAeterna", "Ratio", "Iustitia", "Ordo"]
@english_summary "Sin is fittingly divided by proximate disrupted order into sins against God, oneself, and neighbor (though commonly against God as opposing eternal law), with RES_1 addressing all three objections while RES_2 and RES_3 further refute OBJ_2 and OBJ_3."
-/
def thesis_I_II_q72_a4 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  S.divisioConveniensOrdo ∧
  (∀ s : U, S.peccatum s →
    S.contraDeumCommuniter s ∧
    (S.ordoPeccati s = OrdoPeccati.inDeum ∨
      S.ordoPeccati s = OrdoPeccati.inSeipsum ∨
      S.ordoPeccati s = OrdoPeccati.inProximum)) ∧
  (∀ s1 s2 : U, S.peccatum s1 → S.peccatum s2 →
    S.ordoPeccati s1 ≠ S.ordoPeccati s2 → S.distinguunturSpecie s1 s2) ∧
  (disputatio_I_II_q72_a4 ResponsioQ72A4.res1 ObiectioQ72A4.obj1 = some NexusDisputationis.refutedPremise ∧
    S.objQ72A4RefutedBy ResponsioQ72A4.res1 ObiectioQ72A4.obj1) ∧
  (disputatio_I_II_q72_a4 ResponsioQ72A4.res1 ObiectioQ72A4.obj2 = some NexusDisputationis.refutedPremise ∧
    S.objQ72A4RefutedBy ResponsioQ72A4.res1 ObiectioQ72A4.obj2) ∧
  (disputatio_I_II_q72_a4 ResponsioQ72A4.res1 ObiectioQ72A4.obj3 = some NexusDisputationis.refutedPremise ∧
    S.objQ72A4RefutedBy ResponsioQ72A4.res1 ObiectioQ72A4.obj3) ∧
  (disputatio_I_II_q72_a4 ResponsioQ72A4.res2 ObiectioQ72A4.obj2 = some NexusDisputationis.refutedPremise ∧
    S.objQ72A4RefutedBy ResponsioQ72A4.res2 ObiectioQ72A4.obj2) ∧
  (disputatio_I_II_q72_a4 ResponsioQ72A4.res3 ObiectioQ72A4.obj3 = some NexusDisputationis.refutedPremise ∧
    S.objQ72A4RefutedBy ResponsioQ72A4.res3 ObiectioQ72A4.obj3)

/--
@provenance st_id="I-II.q72.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "ReatusPoenae", "FinisUltimus"]
@english_summary "Mortal and venial sin divide sin essentially according to irreparable aversion from the ultimate end versus reparable disorder, which grounds the consequent distinction in debt of punishment."
-/
def thesis_I_II_q72_a5 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ s : U, S.peccatum s →
    (S.genusReatus s = GenusReatus.peccatumMortale ↔
      S.avertitAFinisUltimo s ∧ ¬ S.reparabilis s) ∧
    (S.genusReatus s = GenusReatus.peccatumVeniale ↔
      ¬ S.avertitAFinisUltimo s ∧ S.reparabilis s)) ∧
  (∀ s1 s2 : U, S.peccatum s1 → S.peccatum s2 →
    S.genusReatus s1 ≠ S.genusReatus s2 → S.reatusDiversificatGenus s1 s2)

/--
@provenance st_id="I-II.q72.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Commissio", "Omissio", "ActusHumanus", "Obiectum", "SpeciesMoralis"]
@english_summary "Sins of commission and omission differ materially as positive act versus negation, yet do not necessarily differ formally in moral species when both oppose the same precept and virtue."
-/
def thesis_I_II_q72_a6 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ s1 s2 : U, S.peccatum s1 → S.peccatum s2 →
    S.modalitasActus s1 = ModalitasActus.commissio →
    S.modalitasActus s2 = ModalitasActus.omissio →
    S.commissioEtOmissioPred.secundumQuid RespectusMaterialisFormalis.materialiter (s1, s2) ∧
    (S.speciesMoralis s1 = S.speciesMoralis s2 →
      ¬ S.commissioEtOmissioPred.secundumQuid RespectusMaterialisFormalis.formaliter (s1, s2))

/--
@provenance st_id="I-II.q72.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Cogitatio", "Locutio", "Opus", "Motus", "SecundumQuid"]
@english_summary "Sins of thought, word, and deed are fittingly distinguished as three progressive degrees of completion within one sinful movement rather than three independent formal species."
-/
def thesis_I_II_q72_a7 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  S.divisioConveniensProcessus ∧
  (∀ s : U, S.peccatum s →
    S.gradusProcessus s = GradusProcessusPeccati.cogitatio ∨
    S.gradusProcessus s = GradusProcessusPeccati.locutio ∨
    S.gradusProcessus s = GradusProcessusPeccati.opus) ∧
  (∀ s1 s2 : U, S.peccatum s1 → S.peccatum s2 →
    S.estEiusdemSpecieiGradus s1 s2 →
    S.gradusProcessus s1 ≠ S.gradusProcessus s2 →
    S.speciesMoralis s1 = S.speciesMoralis s2 ∧ ¬ S.distinguunturSpecie s1 s2)

/--
@provenance st_id="I-II.q72.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abundantia", "Defectus", "Motus", "Ratio", "Obiectum"]
@english_summary "Excess and deficiency diverge in opposite directions from the mean of reason through contrary movements and objects, and therefore constitute specifically distinct sins."
-/
def thesis_I_II_q72_a8 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ s1 s2 : U, S.peccatum s1 → S.peccatum s2 →
    S.deviatioAMedio s1 = DeviatioAMedio.abundantia →
    S.deviatioAMedio s2 = DeviatioAMedio.defectus →
    S.motus s1 ≠ S.motus s2 ∧
    S.distinguunturSpecie s1 s2

/--
@provenance st_id="I-II.q72.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "Obiectum", "Ratio", "SpeciesMoralis"]
@english_summary "A circumstance diversifies the species of sin precisely when it enters the condition of the object and introduces a new special repugnance to reason, not merely as an accidental accompaniment."
-/
def thesis_I_II_q72_a9 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ c s1 s2 : U, S.circumstantia c → S.peccatum s1 → S.peccatum s2 →
    (S.circumstantiaDiversificatSpeciem c s1 s2 ↔
      S.estInCondicioneObiecti c s1 ∧
      S.additSpecialemRepugnantiamRationi c s1 ∧
      S.distinguunturSpecie s1 s2)

/-! ## Quaestio 73: De comparatione peccatorum ad invicem -/

/--
@provenance st_id="I-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Vitium", "Ratio", "BonumCommutabile", "Intentio"]
@english_summary "Sins are not connected with one another on the side of turning toward diverse mutable goods, which diverge from one another and from the unity of reason, even though any mortal sin separates from charity."
-/
def thesis_I_II_q73_a1 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∃ s1 s2 : U, S.peccatum s1 ∧ S.peccatum s2 ∧
    S.bonumCommutabile s1 ≠ S.bonumCommutabile s2 ∧
    ¬ S.connexum s1 s2) ∧
  (∀ s : U, S.peccatum s →
    S.genusReatus s = GenusReatus.peccatumMortale → S.separatACaritate s)

/--
@provenance st_id="I-II.q73.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Ratio", "Gravitas", "Motus"]
@english_summary "Rejecting the Stoic doctrine of equality, sins are not all equal because acts depart more or less from the rectitude of reason and from due order to the end."
-/
def thesis_I_II_q73_a2 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∃ s1 s2 : U, S.peccatum s1 ∧ S.peccatum s2 ∧
    S.gravitas s1 > S.gravitas s2 ∧
    S.gravior s1 s2 ∧
    ¬ S.gravior s2 s1

/--
@provenance st_id="I-II.q73.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Obiectum", "Gravitas", "Ratio"]
@english_summary "Because sin derives its species from its object, the gravity of sins varies per se according to the dignity and order of their objects relative to the order of reason."
-/
def thesis_I_II_q73_a3 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ s1 s2 : U, S.peccatum s1 → S.peccatum s2 → S.ceterisParibus s1 s2 →
    (S.dignitasObiecti (S.obiectum s1) > S.dignitasObiecti (S.obiectum s2) →
      S.gravior s1 s2 ∧ S.gravitas s1 > S.gravitas s2)

/--
@provenance st_id="I-II.q73.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Peccatum", "Gravitas", "Iustitia"]
@english_summary "The gravity of a sin varies per se according to the excellence of the virtue to which it is directly opposed, so sins directly opposing higher virtues are graver, ceteris paribus."
-/
def thesis_I_II_q73_a4 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ s1 s2 v1 v2 : U,
    S.peccatum s1 → S.peccatum s2 → S.virtus v1 → S.virtus v2 →
    S.opponiturDirecte s1 v1 → S.opponiturDirecte s2 v2 →
    S.ceterisParibus s1 s2 →
    (S.dignitasVirtutis v1 > S.dignitasVirtutis v2 →
      S.gravior s1 s2 ∧ S.gravitas s1 > S.gravitas s2) ∧
    (S.genusVirtutis v1 = GenusVirtutis.theologica →
      S.genusVirtutis v2 = GenusVirtutis.moralisIntellectualis →
      S.dignitasVirtutis v1 > S.dignitasVirtutis v2)

/--
@provenance st_id="I-II.q73.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumSpirituale", "PeccatumCarnale", "Simpliciter", "SecundumQuid", "Culpa", "Turpitudo"]
@english_summary "Spiritual sins are simpliciter of greater guilt than carnal sins, ceteris paribus, even though carnal sins may secundum quid be called more shameful by degrading man toward animal appetite."
-/
def thesis_I_II_q73_a5 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ s c : U, S.peccatum s → S.peccatum c →
    S.peccatumSpirituale s → S.peccatumCarnale c → S.ceterisParibus s c →
    S.gravior s c ∧
    S.gravitasEtTurpitudoCarnalis.simpliciter (s, c) ∧
    S.gravitasEtTurpitudoCarnalis.secundumQuid RespectusGravitatis.culpa (s, c) ∧
    S.gravitasEtTurpitudoCarnalis.secundumQuid RespectusGravitatis.turpitudo (c, s)

/--
@provenance st_id="I-II.q73.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Ignorantia", "Infirmitas", "CertaMalitia", "Gravitas"]
@english_summary "Sin's gravity depends on its cause insofar as the cause increases or diminishes voluntariness: deliberate malice exceeds weakness or passion, which exceeds ignorance, ceteris paribus."
-/
def thesis_I_II_q73_a6 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ s1 s2 : U, S.peccatum s1 → S.peccatum s2 → S.ceterisParibus s1 s2 →
    (S.gradusVoluntarii s1 > S.gradusVoluntarii s2 → S.gravior s1 s2) ∧
    (S.causaPeccati s1 = CausaPeccati.exCertaMalitia →
      S.causaPeccati s2 = CausaPeccati.exInfirmitate →
      S.gradusVoluntarii s1 > S.gradusVoluntarii s2 ∧ S.gravior s1 s2) ∧
    (S.causaPeccati s1 = CausaPeccati.exInfirmitate →
      S.causaPeccati s2 = CausaPeccati.exIgnorantia →
      S.gradusVoluntarii s1 > S.gradusVoluntarii s2 ∧ S.gravior s1 s2)

/--
@provenance st_id="I-II.q73.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Gravitas", "SpeciesMoralis", "Deordinatio"]
@english_summary "A circumstance aggravates a sin in three ways: by shifting it into a graver species, by multiplying the same species, or by increasing the degree of inordination within the same species."
-/
def thesis_I_II_q73_a7 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ c s : U, S.circumstantia c → S.peccatum s → S.aggravat c s →
    (S.modusAggravandi c s = ModusCircumstantiaeAggravantis.mutatSpeciem →
      S.estInCondicioneObiecti c s ∧ S.additSpecialemRepugnantiamRationi c s) ∧
    (S.modusAggravandi c s = ModusCircumstantiaeAggravantis.multiplicatEandemSpeciem →
      ∃ s0 : U, S.peccatum s0 ∧ S.speciesMoralis s0 = S.speciesMoralis s ∧ S.gravior s s0) ∧
    (S.modusAggravandi c s = ModusCircumstantiaeAggravantis.augetDeordinationem →
      ∃ s0 : U, S.peccatum s0 ∧ S.speciesMoralis s0 = S.speciesMoralis s ∧ S.gravior s s0)

/--
@provenance st_id="I-II.q73.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Nocumentum", "Intentio", "PerSe", "PerAccidens", "SecundumQuid"]
@english_summary "Harm aggravates sin directly when foreseen (whether intended or not), indirectly when unforeseen yet following per se from the sinful act, and not at all when neither foreseen nor intended and following merely per accidens."
-/
def thesis_I_II_q73_a8 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ n s : U, S.nocumentum n → S.peccatum s →
    ((S.relatioNocumenti n s = RelatioNocumenti.praevisumEtIntentum ∨
      S.relatioNocumenti n s = RelatioNocumenti.praevisumNonIntentum) →
      S.aggravat n s ∧
      S.aggravatNocumentumPred.secundumQuid RespectusNocumenti.directe (n, s)) ∧
    (S.relatioNocumenti n s = RelatioNocumenti.praevisumEtIntentum → S.intentio s n) ∧
    (S.relatioNocumenti n s = RelatioNocumenti.necPraevisumNecIntentum →
      S.sequiturPerSe n s →
      S.aggravat n s ∧
      S.aggravatNocumentumPred.secundumQuid RespectusNocumenti.indirecte (n, s)) ∧
    (S.relatioNocumenti n s = RelatioNocumenti.necPraevisumNecIntentum →
      ¬ S.sequiturPerSe n s →
      ¬ S.aggravat n s)

/--
@provenance st_id="I-II.q73.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Obiectum", "Gravitas", "Iustitia"]
@english_summary "Because the person sinned against functions as the object of the sin, greater dignity of the offended person aggravates the sin, ceteris paribus."
-/
def thesis_I_II_q73_a9 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ s1 s2 : U, S.peccatum s1 → S.peccatum s2 → S.ceterisParibus s1 s2 →
    S.persona (S.personaInQuamPeccatur s1) →
    S.persona (S.personaInQuamPeccatur s2) →
    S.dignitasPersonae (S.personaInQuamPeccatur s1) > S.dignitasPersonae (S.personaInQuamPeccatur s2) →
    S.gravior s1 s2 ∧ S.aggravat (S.personaInQuamPeccatur s1) s1

/--
@provenance st_id="I-II.q73.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Gravitas", "Simpliciter", "SecundumQuid", "Voluntarium"]
@english_summary "In deliberate sin, greater excellence and dignity of the sinning person aggravate the sin, whereas in sudden sins of passion greater resistance may mitigate guilt secundum quid."
-/
def thesis_I_II_q73_a10 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ s1 s2 : U, S.peccatum s1 → S.peccatum s2 → S.ceterisParibus s1 s2 →
    S.persona (S.personaPeccans s1) →
    S.persona (S.personaPeccans s2) →
    S.dignitasPersonae (S.personaPeccans s1) > S.dignitasPersonae (S.personaPeccans s2) →
    (S.exDeliberatione s1 → S.exDeliberatione s2 →
      S.gravior s1 s2 ∧
      S.aggravat (S.personaPeccans s1) s1 ∧
      S.aggravatPersonaPeccansPred.secundumQuid RespectusDeliberationis.exDeliberatione
        (S.personaPeccans s1, s1)) ∧
    (¬ S.exDeliberatione s1 →
      S.ordoModalis.possibile
        (¬ S.aggravatPersonaPeccansPred.secundumQuid RespectusDeliberationis.exSubreptionePassionis
          (S.personaPeccans s1, s1)))

end FormalSumma.BlindA.I_II_Q71_Q73_DeVitiisEtPeccatis
