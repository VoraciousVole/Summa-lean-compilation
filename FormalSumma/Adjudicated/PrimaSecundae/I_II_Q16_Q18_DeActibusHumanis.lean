import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.I_II_Q16_Q18_DeActibusHumanis

/-!
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "UltimusFinis", "Electio", "Ratio", "Imperium", "Habitus", "Virtus", "Simpliciter", "SecundumQuid", "Ens", "Esse", "Substantia", "Accidens", "Motus", "Conveniens", "PerSe", "PerAccidens", "Natura", "Circumstantia"]
@english_summary "Wave-4 Tier-1 semantically deepened Adjudicated Lean 4 formalization of Summa Theologiae I-II, qq. 16-18 (De usu, De imperio, and De bonitate et malitia humanorum actuum in generali; 24 articles, S3_ACTION_LAW_VIRTUE) over rich typed domain carriers, Kernel structures (OntologiaPrima, OrdoModalis, QualifiedPred, DistinctioReEtRatione), deductive implicit-premise bridges (IP-0161..IP-0165), and complete negatively-guarded Disputatio edges across all 24 articles."
-/

namespace FormalSumma.Adjudicated.I_II_Q16_Q18_DeActibusHumanis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q16_Q18_DeActibusHumanis

/-! ### Domain Taxonomies (Reconciled from BlindA & BlindB) -/

/-- Qualifying respects (*respectus*) for *usus* (`ST I-II, q. 16`). -/
inductive RespectusUsus where
  | propriaRatio
  | instinctusNaturalis
  | finisIntermedius
  | finisUltimusPerSe
  | ordinatioRationis
  deriving DecidableEq, Repr

/-- Qualifying respects (*respectus*) for *imperium* (`ST I-II, q. 17`). -/
inductive RespectusImperii where
  | secundumOrdinationemRationis
  | secundumVirtutemMoventemVoluntatis
  | secundumExercitiumActus
  | secundumAssensumEvidentem
  | secundumAssensumNonEvidentem
  | actusNaturalisSineApprehensione
  | actusPraeviusAutDispositioCorporis
  deriving DecidableEq, Repr

/-- Respects qualifying the unity and distinction of command and commanded act (`ST I-II, q. 17, a. 4`). -/
inductive RespectusUnitatisImperii where
  | secundumFormamEtMateriamActusHumani
  | secundumDiversasPotentias
  deriving DecidableEq, Repr

/-- Qualifying respects (*respectus*) for moral goodness and malice (`ST I-II, q. 18`). -/
inductive RespectusBonitatis where
  | secundumEsseActuale
  | secundumObiectum
  | secundumCircumstantiam
  | secundumFinem
  deriving DecidableEq, Repr

/-- Soul powers involved in *usus* and *imperium*. -/
inductive FacultasActus where
  | ratio
  | voluntas
  | appetitusSensitivus
  | animaVegetabilis
  | potentiaMotivaExterna
  deriving DecidableEq, Repr

/-- Distinction of appetite (*appetitus naturalis*, *animalis*, *rationalis*) (`ST I-II, q. 17, a. 8`). -/
inductive ModusAppetitus where
  | appetitusNaturalis
  | appetitusAnimalis
  | appetitusRationalis
  deriving DecidableEq, Repr

/-- Mode of governance distinguishing despotic from politic/royal rule (`ST I-II, q. 17, a. 7`). -/
inductive ModusPrincipatus where
  | despoticus
  | politicusEtRegalis
  deriving DecidableEq, Repr

/-- Twofold relation of the will to the thing willed (`ST I-II, q. 16, a. 4`). -/
inductive HabitudoVoluntatis where
  | proportioInternaAdRem
  | realisAssecutioVelExsecutio
  deriving DecidableEq, Repr

/-- Structural stage of human action ordering choice, referring use, command, and executive use (`ST I-II, q. 16, a. 4` & `q. 17, a. 3`). -/
inductive GradusExecutionis where
  | electioInterna
  | ususInRationeReferente
  | imperiumRationis
  | ususPotentiaeExecutivae
  | actusAlius
  deriving DecidableEq, Repr

/-- Moral qualification of an action (`bonum`, `malum`, `indifferens`). -/
inductive QualitasMoralis where
  | bonum
  | malum
  | indifferens
  deriving DecidableEq, Repr

/-- Relation of an act's object to the order of *ratio* (`ST I-II, q. 18, aa. 2, 5, 8`). -/
inductive ConditioObiecti where
  | conveniensRationi
  | repugnansRationi
  | neuterAdRationem
  deriving DecidableEq, Repr

/-- Effect of a circumstance on moral species versus degree (`ST I-II, q. 18, aa. 10-11`). -/
inductive ConditioCircumstantiae where
  | mutatOrdinemRationisSpecialem
  | augetQuantitatemTantum
  deriving DecidableEq, Repr

/-! ### Complete Negatively-Guarded Disputatio Architecture Across All 24 Articles -/

/-- Enumeration of all 24 articles of `ST I-II, qq. 16-18`. -/
inductive ArticulusQ16Q18 where
  | q16_a1 | q16_a2 | q16_a3 | q16_a4
  | q17_a1 | q17_a2 | q17_a3 | q17_a4 | q17_a5 | q17_a6 | q17_a7 | q17_a8 | q17_a9
  | q18_a1 | q18_a2 | q18_a3 | q18_a4 | q18_a5 | q18_a6 | q18_a7 | q18_a8 | q18_a9 | q18_a10 | q18_a11
  deriving DecidableEq, Repr

/-- Whether an article follows a standard bijective 1-to-1 reply schedule (`true`) or a non-bijective map (`q17_a6`, `q17_a8`). -/
def estArticulusBijectivus : ArticulusQ16Q18 → Bool
  | .q17_a6 => false
  | .q17_a8 => false
  | _       => true

/-- Disputatio reply taxonomy matching the packet map. -/
inductive ModusResponsionis where
  | refutatioPraemissae
  | distinctioSecundumQuid
  | responsioDirectaInCorpore
  deriving DecidableEq, Repr

/-- Objections of `I-II.q17.a6` (3 OBJ, 1 SC, 2 RES; `obj3` answered directly in *respondeo*). -/
inductive ObiectioQ17A6 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Dedicated *ad* replies of `I-II.q17.a6` (`RES_1`, `RES_2`). -/
inductive ResponsioQ17A6 where
  | res1
  | res2
  deriving DecidableEq, Repr

/-- Canonical total finite *ad*-reply map for `I-II.q17.a6`. -/
def canonicalMappaDisputatioQ17A6 : ResponsioQ17A6 → ObiectioQ17A6 × ModusResponsionis
  | .res1 => (.obj1, .refutatioPraemissae)
  | .res2 => (.obj2, .refutatioPraemissae)

/-- Canonical direct-response indicator for `I-II.q17.a6` (`OBJ_3` answered directly in *respondeo*). -/
def canonicalDirectRespQ17A6 : ObiectioQ17A6 → Bool
  | .obj3 => true
  | _     => false

/-- Objections of `I-II.q17.a8` (3 OBJ, 1 SC, 3 RES, many-to-many relation). -/
inductive ObiectioQ17A8 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Dedicated *ad* replies of `I-II.q17.a8` (`RES_1`, `RES_2`, `RES_3`). -/
inductive ResponsioQ17A8 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Canonical `Option`-valued functional Disputatio map for `I-II.q17.a8`. -/
def canonicalMappaDisputatioQ17A8 : ResponsioQ17A8 → ObiectioQ17A8 → Option ModusResponsionis
  | .res1, .obj1 => some .refutatioPraemissae
  | .res2, .obj1 => some .distinctioSecundumQuid
  | .res2, .obj2 => some .distinctioSecundumQuid
  | .res2, .obj3 => some .distinctioSecundumQuid
  | .res3, .obj3 => some .refutatioPraemissae
  | _,     _     => none

/-! ### Semantically Deepened Typed State Record (`I_II_Q16_Q18_DeActibusHumanisState`) -/

/--
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "UltimusFinis", "Electio", "Ratio", "Imperium", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Circumstantia"]
@english_summary "Richly typed domain state for ST I-II, qq. 16-18 (24 articles) over explicit carriers, Kernel structures (OntologiaPrima, OrdoModalis, QualifiedPred, DistinctioReEtRatione), functional classifiers, negatively-guarded Disputatio maps across all 24 articles, and isolated implicit premises (IP-0161..IP-0165)."
-/
structure I_II_Q16_Q18_DeActibusHumanisState where
  -- Rich domain carriers
  Entitas        : Type
  Actus          : Type
  Obiectum       : Type
  SpeciesMoralis : Type
  -- Core Kernel structures & isolated implicit premises
  ontologia                   : OntologiaPrima Entitas
  ordoModalis                 : OrdoModalis
  ip                          : ImplicitPremisesI_II_Q16_Q18_DeActibusHumanis
  ususObiectiPred             : QualifiedPred Obiectum RespectusUsus
  ususAgentisPred             : QualifiedPred Entitas RespectusUsus
  imperiumQualPred            : QualifiedPred Actus RespectusImperii
  imperariPred                : QualifiedPred Actus RespectusImperii
  unumInGenereMoris           : QualifiedPred (Actus × Actus) RespectusUnitatisImperii
  distinctioImperiiEtImperati : DistinctioReEtRatione Actus
  bonitasPred                 : QualifiedPred Actus RespectusBonitatis
  malitiaPred                 : QualifiedPred Actus RespectusBonitatis
  -- Rich typed structural functions & classifiers
  agensActus                                  : Actus → Entitas
  facultasActus                               : Actus → FacultasActus
  genusActus                                  : Actus → GenusActus
  applicatAdOperationem                       : Actus → Entitas → Bool
  praesupponitActumRationis                   : Actus → Bool
  estAnimalBrutum                             : Entitas → Bool
  cognoscitProportionemAdFinem                : Entitas → Bool
  agitImpetuNaturali                          : Entitas → Bool
  estFinisIntermedius                         : Obiectum → Bool
  ordoActusHumani                             : Actus → GradusExecutionis
  habitudoVoluntatisActus                     : Actus → Option HabitudoVoluntatis
  estImperiumActus                            : Actus → Bool
  ordinatCumIntimatione                       : Actus → Bool
  praesupponitVirtutemVoluntatis              : Actus → Bool
  estActusVoluntatisInPotestate               : Actus → Bool
  estPrimusMotusNaturalisVoluntatis           : Actus → Bool
  modusAppetitusActus                         : Actus → ModusAppetitus
  principatusRationisSuper                    : FacultasActus → Option ModusPrincipatus
  potestResisterePerPassionesVelImaginationem : Actus → Bool
  habetDispositionemPraeviaCorporis           : Actus → Bool
  habetEsseActualeActus                       : Actus → Bool
  habetPlenitudinemEssendiDebitam             : Actus → Bool
  conditioObiectiActus                        : Actus → ConditioObiecti
  circumstantiaEntitasQ18                     : Actus → Entitas
  circumstantiaeDebitae                       : Actus → Bool
  finisDebitus                                : Actus → Bool
  qualitasSpecieiExObiecto                    : Actus → QualitasMoralis
  qualitasIndividuiActus                      : Actus → QualitasMoralis
  obiectumActus                               : Actus → Obiectum
  finisActus                                  : Actus → Obiectum
  actusInteriorVoluntatis                     : Actus → Actus
  estActusExteriorImperatus                   : Actus → Bool
  speciesExObiecto                            : Actus → SpeciesMoralis
  speciesExFine                               : Actus → SpeciesMoralis
  relatioObiectiAdFinem                       : Actus → CausalitasModus
  conditioCircumstantiaeActus                 : Actus → ConditioCircumstantiae
  circumstantiaAugetGradum                    : Actus → Bool
  -- Complete Disputatio edge maps across all 24 articles
  mappaDisputatioQ17A6     : ResponsioQ17A6 → ObiectioQ17A6 × ModusResponsionis
  directRespQ17A6          : ObiectioQ17A6 → Bool
  mappaDisputatioQ17A8     : ResponsioQ17A8 → ObiectioQ17A8 → Option ModusResponsionis
  mappaDisputatioOrdinaria : ArticulusQ16Q18 → Nat → Nat → Option ModusResponsionis
  -- Typed domain predicates & relations (zero bare Prop fields)
  estUsusActus                       : Actus → Prop
  utitur                             : Actus → Obiectum → Prop
  estFruitio                         : Actus → Prop
  fruitur                            : Actus → Obiectum → Prop
  estUltimusFinis                    : Obiectum → Prop
  estAdFinem                         : Obiectum → Prop
  praeceditInOrdineActus             : Actus → Actus → Prop
  imperatActum                       : Actus → Actus → Prop
  estExercitiumRationis              : Actus → Prop
  estApprehensioEvidens              : Actus → Prop
  estAssensusVoluntarius             : Actus → Prop
  organumPotentiaeMotivae            : Actus → Prop
  motusVoluntariusMembri             : Actus → Prop
  impedimentumOrgani                 : Actus → Prop
  speciesFormalis                    : Actus → SpeciesMoralis → Prop
  speciesMaterialis                  : Actus → SpeciesMoralis → Prop
  contineturSubGenere                : SpeciesMoralis → SpeciesMoralis → Prop
  circumstantiaConstituitNovamSpeciem : Actus → Prop

/-! ### Question-Level & Disputatio Axiomatizations (`RespondeoBody`) -/

/-- Negatively-guarded standard bijective Disputatio invariant for an unflagged article in `ST I-II, qq. 16-18`. -/
def DisputatioBijectivaArticuli (M : I_II_Q16_Q18_DeActibusHumanisState) (art : ArticulusQ16Q18) : Prop :=
  estArticulusBijectivus art = true ∧
  (∀ n : Nat, n < 3 → (M.mappaDisputatioOrdinaria art n n).isSome = true) ∧
  (∀ r o : Nat, r ≠ o → M.mappaDisputatioOrdinaria art r o = none)

/-- Doctrinal clauses for `ST I-II, q. 16` (*De usu*, 4 articles). -/
def RespondeoQ16 (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  -- q16.a1: usus is an act of the will applying powers to operation, presupposing directing reason
  ((∀ u, M.estUsusActus u →
      M.facultasActus u = .voluntas ∧
      M.praesupponitActumRationis u = true ∧
      (∃ p, M.applicatAdOperationem u p = true)) ∧
   (∃ u, M.estUsusActus u)) ∧
  -- q16.a2: rational creatures know proportion to end and use simpliciter; brutes lack simpliciter, have instinctusNaturalis secundumQuid
  ((∀ e, M.ontologia.gradus e = .substantiaCompositaRationalis →
      M.cognoscitProportionemAdFinem e = true ∧ M.ususAgentisPred.simpliciter e) ∧
   (∀ e, M.estAnimalBrutum e = true →
      M.ontologia.gradus e = .substantiaCorporeaBruta ∧
      M.cognoscitProportionemAdFinem e = false ∧
      ¬ M.ususAgentisPred.simpliciter e ∧
      M.ususAgentisPred.secundumQuid .instinctusNaturalis e) ∧
   (∃ r b, M.ontologia.gradus r = .substantiaCompositaRationalis ∧ M.estAnimalBrutum b = true)) ∧
  -- q16.a3: explicit estFruitio/fruitur for estUltimusFinis, strict exclusion of finisUltimusPerSe from simpliciter & secundumQuid use, and estAdFinem & not estUltimusFinis for utitur
  ((∀ f, M.estUltimusFinis f →
      (∃ fr, M.estFruitio fr ∧ M.fruitur fr f) ∧
      ¬ M.ususObiectiPred.simpliciter f ∧
      ¬ M.ususObiectiPred.secundumQuid .finisUltimusPerSe f ∧
      (∀ u, ¬ M.utitur u f)) ∧
   (∀ u x, M.utitur u x →
      M.estUsusActus u ∧
      M.estAdFinem x ∧
      ¬ M.estUltimusFinis x ∧
      M.ususObiectiPred.simpliciter x) ∧
   (∀ x, M.estFinisIntermedius x = true →
      M.estAdFinem x ∧ ¬ M.estUltimusFinis x ∧
      M.ususObiectiPred.secundumQuid .finisIntermedius x) ∧
   (∃ f, M.estUltimusFinis f) ∧
   (∃ u x, M.utitur u x ∧ M.estFinisIntermedius x = true)) ∧
  -- q16.a4: electio terminates in internal proportion, executive usus in real execution; electio precedes executive usus
  ((∀ el ue, M.ordoActusHumani el = .electioInterna →
      M.ordoActusHumani ue = .ususPotentiaeExecutivae →
      M.habitudoVoluntatisActus el = some .proportioInternaAdRem ∧
      M.habitudoVoluntatisActus ue = some .realisAssecutioVelExsecutio ∧
      M.praeceditInOrdineActus el ue ∧
      ¬ M.praeceditInOrdineActus ue el) ∧
   (∃ el ue, M.ordoActusHumani el = .electioInterna ∧
      M.ordoActusHumani ue = .ususPotentiaeExecutivae))

/-- Doctrinal clauses for `ST I-II, q. 17` (*De imperio*, 9 articles, with `q17.a9` `despoticus` reversal fixed). -/
def RespondeoQ17 (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  -- q17.a1: imperium essentially an act of reason ordering with intimation, retaining motive virtue from prior will-act
  ((∀ i, M.estImperiumActus i = true →
      M.facultasActus i = .ratio ∧
      M.ordinatCumIntimatione i = true ∧
      M.praesupponitVirtutemVoluntatis i = true ∧
      M.imperiumQualPred.simpliciter i ∧
      M.imperiumQualPred.secundumQuid .secundumVirtutemMoventemVoluntatis i) ∧
   (∃ i, M.estImperiumActus i = true)) ∧
  -- q17.a2: brute animals lack reason and command, acting by natural impulse
  ((∀ a, M.estAnimalBrutum (M.agensActus a) = true →
      M.estImperiumActus a = false ∧ M.agitImpetuNaturali (M.agensActus a) = true) ∧
   (∃ a, M.estAnimalBrutum (M.agensActus a) = true)) ∧
  -- q17.a3: referring use in reason precedes command; command precedes executive use
  ((∀ ur imp ue,
      M.ordoActusHumani ur = .ususInRationeReferente →
      M.ordoActusHumani imp = .imperiumRationis →
      M.ordoActusHumani ue = .ususPotentiaeExecutivae →
      M.praeceditInOrdineActus ur imp ∧
      ¬ M.praeceditInOrdineActus imp ur ∧
      M.praeceditInOrdineActus imp ue ∧
      ¬ M.praeceditInOrdineActus ue imp) ∧
   (∃ ur imp ue,
      M.ordoActusHumani ur = .ususInRationeReferente ∧
      M.ordoActusHumani imp = .imperiumRationis ∧
      M.ordoActusHumani ue = .ususPotentiaeExecutivae)) ∧
  -- q17.a4: moral-whole unity (simpliciter & secundumFormamEtMateriamActusHumani, denying secundumDiversasPotentias) vs real faculty plurality (differensRatione & not idemRe)
  ((∀ c a, M.imperatActum c a →
      M.estImperiumActus c = true ∧
      M.facultasActus c ≠ M.facultasActus a ∧
      M.unumInGenereMoris.simpliciter (c, a) ∧
      M.unumInGenereMoris.secundumQuid .secundumFormamEtMateriamActusHumani (c, a) ∧
      ¬ M.unumInGenereMoris.secundumQuid .secundumDiversasPotentias (c, a) ∧
      M.distinctioImperiiEtImperati.differensRatione c a ∧
      ¬ M.distinctioImperiiEtImperati.idemRe c a) ∧
   (∃ c a, M.imperatActum c a)) ∧
  -- q17.a5: acts of the will in our power are commanded; first natural motion of the will is uncommanded (halting regress)
  ((∀ a, M.estActusVoluntatisInPotestate a = true →
      M.facultasActus a = .voluntas ∧ M.imperariPred.simpliciter a) ∧
   (∀ a, M.estPrimusMotusNaturalisVoluntatis a = true →
      M.facultasActus a = .voluntas ∧ ¬ M.imperariPred.simpliciter a) ∧
   (∃ a1 a0, M.estActusVoluntatisInPotestate a1 = true ∧
      M.estPrimusMotusNaturalisVoluntatis a0 = true)) ∧
  -- q17.a6: conditional guards estApprehensioEvidens (not commanded) vs estAssensusVoluntarius (commanded) + self-reflexive exercise
  ((∀ a, M.facultasActus a = .ratio → M.estExercitiumRationis a →
      M.imperariPred.secundumQuid .secundumExercitiumActus a) ∧
   (∀ a, M.facultasActus a = .ratio → M.estApprehensioEvidens a →
      ¬ M.imperariPred.simpliciter a ∧
      ¬ M.imperariPred.secundumQuid .secundumAssensumEvidentem a) ∧
   (∀ a, M.facultasActus a = .ratio → M.estAssensusVoluntarius a →
      M.imperariPred.simpliciter a ∧
      M.imperariPred.secundumQuid .secundumAssensumNonEvidentem a) ∧
   (∀ a, ¬ (M.estApprehensioEvidens a ∧ M.estAssensusVoluntarius a)) ∧
   (∃ aEv aVol, M.facultasActus aEv = .ratio ∧ M.estApprehensioEvidens aEv ∧
      M.estExercitiumRationis aEv ∧
      M.facultasActus aVol = .ratio ∧ M.estAssensusVoluntarius aVol)) ∧
  -- q17.a7: sensitive appetite governed by politic/royal (not despotic) rule, admitting antecedent resistance
  ((∀ a, M.facultasActus a = .appetitusSensitivus →
      M.modusAppetitusActus a = .appetitusAnimalis) ∧
   M.principatusRationisSuper .appetitusSensitivus = some .politicusEtRegalis ∧
   M.principatusRationisSuper .appetitusSensitivus ≠ some .despoticus ∧
   (∃ aOb aRes,
      M.facultasActus aOb = .appetitusSensitivus ∧ M.imperariPred.simpliciter aOb ∧
      M.facultasActus aRes = .appetitusSensitivus ∧
      M.potestResisterePerPassionesVelImaginationem aRes = true ∧
      M.ordoModalis.conveniens (M.imperariPred.simpliciter aOb) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.imperariPred.simpliciter aOb))) ∧
  -- q17.a8: vegetal acts from natural appetite: deny simpliciter and actusNaturalisSineApprehensione, concede actusPraeviusAutDispositioCorporis
  ((∀ a, M.facultasActus a = .animaVegetabilis →
      M.modusAppetitusActus a = .appetitusNaturalis ∧
      ¬ M.imperariPred.simpliciter a ∧
      ¬ M.imperariPred.secundumQuid .actusNaturalisSineApprehensione a ∧
      (M.habetDispositionemPraeviaCorporis a = true →
        M.imperariPred.secundumQuid .actusPraeviusAutDispositioCorporis a)) ∧
   (∃ a, M.facultasActus a = .animaVegetabilis ∧ M.habetDispositionemPraeviaCorporis a = true)) ∧
  -- q17.a9: external bodily members characterized strictly as organs of motive power (no ModusPrincipatus.despoticus forced), denying command simpliciter whenever involuntary or corporally impeded
  ((∀ m, M.organumPotentiaeMotivae m →
      M.facultasActus m = .potentiaMotivaExterna) ∧
   (∀ m, M.organumPotentiaeMotivae m →
      M.motusVoluntariusMembri m → ¬ M.impedimentumOrgani m →
      M.imperariPred.simpliciter m) ∧
   (∀ m, M.organumPotentiaeMotivae m →
      (¬ M.motusVoluntariusMembri m ∨ M.impedimentumOrgani m) →
      ¬ M.imperariPred.simpliciter m) ∧
   (∃ mVol mImp,
      M.organumPotentiaeMotivae mVol ∧ M.motusVoluntariusMembri mVol ∧ ¬ M.impedimentumOrgani mVol ∧
      M.organumPotentiaeMotivae mImp ∧ (¬ M.motusVoluntariusMembri mImp ∨ M.impedimentumOrgani mImp)))

/-- Doctrinal clauses for `ST I-II, q. 18` (*De bonitate et malitia humanorum actuum in generali*, 11 articles). -/
def RespondeoQ18 (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  -- q18.a1: goodness secundum quid from esse actuale; fullness of due being vs privative defect
  ((∀ a, M.habetEsseActualeActus a = true →
      M.bonitasPred.secundumQuid .secundumEsseActuale a) ∧
   (∀ a, M.genusActus a = .actusHumanus →
      (M.habetPlenitudinemEssendiDebitam a = true ↔ M.bonitasPred.simpliciter a)) ∧
   (∃ aMal, M.genusActus aMal = .actusHumanus ∧
      M.habetEsseActualeActus aMal = true ∧
      M.malitiaPred.simpliciter aMal ∧ ¬ M.bonitasPred.simpliciter aMal)) ∧
  -- q18.a2: primary goodness/malice from object's conformity or repugnance to reason
  ((∀ a, M.conditioObiectiActus a = .conveniensRationi →
      M.bonitasPred.secundumQuid .secundumObiectum a ∧
      ¬ M.malitiaPred.secundumQuid .secundumObiectum a) ∧
   (∀ a, M.conditioObiectiActus a = .repugnansRationi →
      M.malitiaPred.secundumQuid .secundumObiectum a ∧
      ¬ M.bonitasPred.secundumQuid .secundumObiectum a)) ∧
  -- q18.a3: circumstances analogous to inhering accidents; defective circumstance induces malice
  ((∀ a, M.ontologia.gradus (M.circumstantiaEntitasQ18 a) = .accidensInhaerens) ∧
   (∀ a, M.genusActus a = .actusHumanus → M.circumstantiaeDebitae a = false →
      M.malitiaPred.secundumQuid .secundumCircumstantiam a ∧
      M.malitiaPred.simpliciter a ∧ ¬ M.bonitasPred.simpliciter a)) ∧
  -- q18.a4: goodness/malice from end + full De Morgan biconditionals for bonum ex integra causa, malum ex quocumque defectu
  ((∀ a, M.finisDebitus a = true → M.bonitasPred.secundumQuid .secundumFinem a) ∧
   (∀ a, M.finisDebitus a = false → M.malitiaPred.secundumQuid .secundumFinem a) ∧
   (∀ a, M.genusActus a = .actusHumanus →
      (M.bonitasPred.simpliciter a ↔
        (M.conditioObiectiActus a ≠ .repugnansRationi ∧
         M.circumstantiaeDebitae a = true ∧
         M.finisDebitus a = true))) ∧
   (∀ a, M.genusActus a = .actusHumanus →
      (M.malitiaPred.simpliciter a ↔
        (M.conditioObiectiActus a = .repugnansRationi ∨
         M.circumstantiaeDebitae a = false ∨
         M.finisDebitus a = false)))) ∧
  -- q18.a5: moral specification from object relative to reason; both good and evil in species exist
  ((∀ a, (M.qualitasSpecieiExObiecto a = .bonum ↔ M.conditioObiectiActus a = .conveniensRationi) ∧
      (M.qualitasSpecieiExObiecto a = .malum ↔ M.conditioObiectiActus a = .repugnansRationi) ∧
      (M.qualitasSpecieiExObiecto a = .indifferens ↔ M.conditioObiectiActus a = .neuterAdRationem)) ∧
   (∃ aB aM, M.genusActus aB = .actusHumanus ∧ M.qualitasSpecieiExObiecto aB = .bonum ∧
      M.genusActus aM = .actusHumanus ∧ M.qualitasSpecieiExObiecto aM = .malum)) ∧
  -- q18.a6: functional obiectumActus (actusInteriorVoluntatis a) = finisActus a + speciesFormalis (from speciesExFine) vs speciesMaterialis (from speciesExObiecto)
  ((∀ a, M.obiectumActus (M.actusInteriorVoluntatis a) = M.finisActus a) ∧
   (∀ a, M.speciesExFine a = M.speciesExObiecto (M.actusInteriorVoluntatis a)) ∧
   (∀ a, M.estActusExteriorImperatus a = true →
      M.speciesFormalis a (M.speciesExFine a) ∧
      M.speciesMaterialis a (M.speciesExObiecto a)) ∧
   (∃ a, M.estActusExteriorImperatus a = true ∧ M.speciesExFine a ≠ M.speciesExObiecto a)) ∧
  -- q18.a7: perSe containment (speciesExObiecto contained under speciesExFine as under a genus) + mutual non-containment for perAccidens
  ((∀ a, M.estActusExteriorImperatus a = true → M.relatioObiectiAdFinem a = .perSe →
      M.contineturSubGenere (M.speciesExObiecto a) (M.speciesExFine a) ∧
      ¬ M.contineturSubGenere (M.speciesExFine a) (M.speciesExObiecto a)) ∧
   (∀ a, M.estActusExteriorImperatus a = true → M.relatioObiectiAdFinem a = .perAccidens →
      ¬ M.contineturSubGenere (M.speciesExObiecto a) (M.speciesExFine a) ∧
      ¬ M.contineturSubGenere (M.speciesExFine a) (M.speciesExObiecto a)) ∧
   (∃ aPS aPA,
      M.estActusExteriorImperatus aPS = true ∧ M.relatioObiectiAdFinem aPS = .perSe ∧
      M.estActusExteriorImperatus aPA = true ∧ M.relatioObiectiAdFinem aPA = .perAccidens)) ∧
  -- q18.a8: existence of actions indifferent in species (object neutral to reason)
  (∃ aIndSp, M.genusActus aIndSp = .actusHumanus ∧
    M.conditioObiectiActus aIndSp = .neuterAdRationem ∧
    M.qualitasSpecieiExObiecto aIndSp = .indifferens) ∧
  -- q18.a9: no individual deliberate actusHumanus is indifferent; non-deliberate actusHominis can be indifferent
  ((∀ a, M.genusActus a = .actusHumanus →
      M.qualitasIndividuiActus a ≠ .indifferens ∧
      (M.bonitasPred.simpliciter a ∨ M.malitiaPred.simpliciter a) ∧
      ¬ (M.bonitasPred.simpliciter a ∧ M.malitiaPred.simpliciter a)) ∧
   (∃ aHom, M.genusActus aHom = .actusHominis ∧
      M.qualitasIndividuiActus aHom = .indifferens ∧
      ¬ M.bonitasPred.simpliciter aHom ∧ ¬ M.malitiaPred.simpliciter aHom)) ∧
  -- q18.a10: circumstance places action in new moral species iff it introduces a special order to reason
  ((∀ a, M.circumstantiaConstituitNovamSpeciem a ↔
      M.conditioCircumstantiaeActus a = .mutatOrdinemRationisSpecialem) ∧
   (∃ aSpec, M.circumstantiaConstituitNovamSpeciem aSpec)) ∧
  -- q18.a11: not every circumstance augmenting goodness or malice changes moral species
  (∃ aAug, M.circumstantiaAugetGradum aAug = true ∧
    M.conditioCircumstantiaeActus aAug = .augetQuantitatemTantum ∧
    ¬ M.circumstantiaConstituitNovamSpeciem aAug)

/-- Complete positively- and negatively-guarded Disputatio soundness across all 24 articles (`M-05`). -/
def RespondeoDisputatio (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  -- I-II.q17.a6: total finite 2-reply map + explicit obj3 non-coverage + negative directResp guards on obj1, obj2
  (M.mappaDisputatioQ17A6 .res1 = (.obj1, .refutatioPraemissae) ∧
   M.mappaDisputatioQ17A6 .res2 = (.obj2, .refutatioPraemissae) ∧
   (∀ r : ResponsioQ17A6, (M.mappaDisputatioQ17A6 r).1 ≠ .obj3) ∧
   M.directRespQ17A6 .obj3 = true ∧
   M.directRespQ17A6 .obj1 = false ∧
   M.directRespQ17A6 .obj2 = false ∧
   (∀ r o : Nat, M.mappaDisputatioOrdinaria .q17_a6 r o = none)) ∧
  -- I-II.q17.a8: Option-valued functional many-to-many map with all 5 active edges and all 4 negative none guards
  (M.mappaDisputatioQ17A8 .res1 .obj1 = some .refutatioPraemissae ∧
   M.mappaDisputatioQ17A8 .res2 .obj1 = some .distinctioSecundumQuid ∧
   M.mappaDisputatioQ17A8 .res2 .obj2 = some .distinctioSecundumQuid ∧
   M.mappaDisputatioQ17A8 .res2 .obj3 = some .distinctioSecundumQuid ∧
   M.mappaDisputatioQ17A8 .res3 .obj3 = some .refutatioPraemissae ∧
   M.mappaDisputatioQ17A8 .res1 .obj2 = none ∧
   M.mappaDisputatioQ17A8 .res1 .obj3 = none ∧
   M.mappaDisputatioQ17A8 .res3 .obj1 = none ∧
   M.mappaDisputatioQ17A8 .res3 .obj2 = none ∧
   (∀ r o : Nat, M.mappaDisputatioOrdinaria .q17_a8 r o = none)) ∧
  -- Negatively-guarded bijective Disputatio across all remaining 22 articles
  (∀ art : ArticulusQ16Q18, estArticulusBijectivus art = true → DisputatioBijectivaArticuli M art)

/-- Conjunction of the five unstated Scholastic/Aristotelian/Patristic bridge premises (`IP-0161`..`IP-0165`). -/
def RespondeoIP (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  M.ip.ip_0161_augustinian_uti_frui_and_faculty_coordination ∧
  M.ip.ip_0162_imperium_synergy_and_hylomorphic_act_unity ∧
  M.ip.ip_0163_non_regress_self_reflexivity_and_politic_rule ∧
  M.ip.ip_0164_ens_bonum_convertibility_and_integra_causa ∧
  M.ip.ip_0165_formal_object_specification_and_ratio_measure

/-- Restrictive `RespondeoBody` conjoining all key doctrinal theses of `ST I-II, qq. 16-18`,
complete negatively-guarded Disputatio soundness across all 24 articles, and `IP-0161`..`IP-0165`. -/
def RespondeoBody (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  RespondeoQ16 M ∧ RespondeoQ17 M ∧ RespondeoQ18 M ∧ RespondeoDisputatio M ∧ RespondeoIP M

/-! ### 24 Adjudicated Article Theorems (`I-II.q16.a1` .. `I-II.q18.a11`) -/

/--
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "Voluntas", "Ratio", "ActusHumanus", "Motus"]
@english_summary "Use (uti) applies an interior or executive principle to an operation and is primarily an act of the will presupposing directing reason."
-/
theorem thm_I_II_q16_a1 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ u, M.estUsusActus u →
      M.facultasActus u = .voluntas ∧
      M.praesupponitActumRationis u = true ∧
      (∃ p, M.applicatAdOperationem u p = true)) ∧
    (∃ u, M.estUsusActus u) ∧
    ¬ (∃ u, M.estUsusActus u ∧ M.facultasActus u = .ratio) ∧
    DisputatioBijectivaArticuli M .q16_a1 := by
  rcases hB with ⟨h16, _, _, hDisp, _⟩
  rcases h16.1 with ⟨hU, hEx⟩
  refine ⟨hU, hEx, ?_, hDisp.2.2 .q16_a1 rfl⟩
  intro ⟨u, hu, hRat⟩
  exact FacultasActus.noConfusion ((hU u hu).1.symm.trans hRat)

/--
@provenance st_id="I-II.q16.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "Ratio", "Substantia", "Simpliciter", "SecundumQuid", "Natura"]
@english_summary "Proper use simpliciter belongs solely to rational creatures knowing the proportion of means to end; irrational animals lack use simpliciter and exhibit only a likeness secundum quid by natural instinct."
-/
theorem thm_I_II_q16_a2 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ e, M.ontologia.gradus e = .substantiaCompositaRationalis →
      M.cognoscitProportionemAdFinem e = true ∧ M.ususAgentisPred.simpliciter e) ∧
    (∀ e, M.estAnimalBrutum e = true →
      ¬ M.ususAgentisPred.simpliciter e ∧
      M.ususAgentisPred.secundumQuid .instinctusNaturalis e) ∧
    ¬ (∃ e, M.estAnimalBrutum e = true ∧ M.ususAgentisPred.simpliciter e) ∧
    DisputatioBijectivaArticuli M .q16_a2 := by
  rcases hB with ⟨h16, _, _, hDisp, hIP⟩
  have hBr := M.ip.bridge_ip_0161_uti_frui_and_grades hIP.1
  rcases h16.2.1 with ⟨hRat, hBrut, _⟩
  exact ⟨hRat,
    fun e hb => hBr.1 M.ususAgentisPred e .instinctusNaturalis (hBrut e hb).2.2.1 (hBrut e hb).2.2.2,
    fun ⟨e, hb, hS⟩ => (hBrut e hb).2.2.1 hS,
    hDisp.2.2 .q16_a2 rfl⟩

/--
@provenance st_id="I-II.q16.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "UltimusFinis", "Simpliciter", "SecundumQuid"]
@english_summary "Explicit Augustinian uti/frui contrast: estUltimusFinis links to enjoyment (estFruitio/fruitur) and strictly excludes both simpliciter and secundumQuid finisUltimusPerSe use, while utitur u x requires estAdFinem x and not estUltimusFinis x."
-/
theorem thm_I_II_q16_a3 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ f, M.estUltimusFinis f →
      (∃ fr, M.estFruitio fr ∧ M.fruitur fr f) ∧
      ¬ M.ususObiectiPred.simpliciter f ∧
      ¬ M.ususObiectiPred.secundumQuid .finisUltimusPerSe f ∧
      (∀ u, ¬ M.utitur u f)) ∧
    (∀ u x, M.utitur u x →
      M.estAdFinem x ∧ ¬ M.estUltimusFinis x ∧ M.ususObiectiPred.simpliciter x) ∧
    (∀ x, M.estFinisIntermedius x = true →
      M.ususObiectiPred.secundumQuid .finisIntermedius x) ∧
    ¬ (∃ f, M.estUltimusFinis f ∧
        (M.ususObiectiPred.simpliciter f ∨ M.ususObiectiPred.secundumQuid .finisUltimusPerSe f)) ∧
    DisputatioBijectivaArticuli M .q16_a3 := by
  rcases hB with ⟨h16, _, _, hDisp, _⟩
  rcases h16.2.2.1 with ⟨hUlt, hUt, hInt, _, _⟩
  refine ⟨hUlt,
    fun u x h => ⟨(hUt u x h).2.1, (hUt u x h).2.2.1, (hUt u x h).2.2.2⟩,
    fun x hx => (hInt x hx).2.2,
    ?_,
    hDisp.2.2 .q16_a3 rfl⟩
  intro ⟨f, hf, hOr⟩
  rcases hOr with hS | hQ
  · exact (hUlt f hf).2.1 hS
  · exact (hUlt f hf).2.2.1 hQ

/--
@provenance st_id="I-II.q16.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "Electio", "ActusHumanus", "Motus"]
@english_summary "Choice (electio) terminates in internal proportion to the means, whereas executive use applies powers to real execution; hence electio precedes executive use and never conversely."
-/
theorem thm_I_II_q16_a4 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ el ue, M.ordoActusHumani el = .electioInterna →
      M.ordoActusHumani ue = .ususPotentiaeExecutivae →
      M.habitudoVoluntatisActus el = some .proportioInternaAdRem ∧
      M.habitudoVoluntatisActus ue = some .realisAssecutioVelExsecutio ∧
      M.praeceditInOrdineActus el ue ∧
      ¬ M.praeceditInOrdineActus ue el) ∧
    (∃ el ue, M.ordoActusHumani el = .electioInterna ∧
      M.ordoActusHumani ue = .ususPotentiaeExecutivae) ∧
    ¬ (∃ el ue, M.ordoActusHumani el = .electioInterna ∧
        M.ordoActusHumani ue = .ususPotentiaeExecutivae ∧
        M.praeceditInOrdineActus ue el) ∧
    DisputatioBijectivaArticuli M .q16_a4 := by
  rcases hB with ⟨h16, _, _, hDisp, _⟩
  rcases h16.2.2.2 with ⟨hOrd, hEx⟩
  exact ⟨hOrd, hEx,
    fun ⟨el, ue, hE, hU, hRev⟩ => (hOrd el ue hE hU).2.2.2 hRev,
    hDisp.2.2 .q16_a4 rfl⟩

/--
@provenance st_id="I-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Simpliciter", "SecundumQuid", "Motus"]
@english_summary "Command (imperium) is essentially an act of reason ordering with intimation while retaining motive efficacy secundum quid from a prior act of the will."
-/
theorem thm_I_II_q17_a1 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ i, M.estImperiumActus i = true →
      M.facultasActus i = .ratio ∧
      M.ordinatCumIntimatione i = true ∧
      M.imperiumQualPred.simpliciter i ∧
      M.imperiumQualPred.secundumQuid .secundumVirtutemMoventemVoluntatis i) ∧
    (∃ i, M.estImperiumActus i = true) ∧
    ¬ (∃ i, M.estImperiumActus i = true ∧ M.facultasActus i = .voluntas) ∧
    DisputatioBijectivaArticuli M .q17_a1 := by
  rcases hB with ⟨_, h17, _, hDisp, hIP⟩
  have hBr := M.ip.bridge_ip_0162_imperium_unity_and_distinction hIP.2.1
  rcases h17.1 with ⟨hImp, hEx⟩
  refine ⟨fun i hi =>
    let h := hImp i hi
    let hQ := hBr.2 M.imperiumQualPred i .secundumVirtutemMoventemVoluntatis h.2.2.2.1 h.2.2.2.2
    ⟨h.1, h.2.1, hQ.1, hQ.2⟩,
    hEx, ?_, hDisp.2.2 .q17_a1 rfl⟩
  intro ⟨i, hi, hVol⟩
  exact FacultasActus.noConfusion ((hImp i hi).1.symm.trans hVol)

/--
@provenance st_id="I-II.q17.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Substantia", "Natura"]
@english_summary "Irrational animals lack reason and therefore cannot elicit command, acting instead by natural impulse."
-/
theorem thm_I_II_q17_a2 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.estAnimalBrutum (M.agensActus a) = true →
      M.estImperiumActus a = false ∧ M.agitImpetuNaturali (M.agensActus a) = true) ∧
    (∃ a, M.estAnimalBrutum (M.agensActus a) = true) ∧
    ¬ (∃ a, M.estAnimalBrutum (M.agensActus a) = true ∧ M.estImperiumActus a = true) ∧
    DisputatioBijectivaArticuli M .q17_a2 := by
  rcases hB with ⟨_, h17, _, hDisp, _⟩
  rcases h17.2.1 with ⟨hBr, hEx⟩
  refine ⟨hBr, hEx, ?_, hDisp.2.2 .q17_a2 rfl⟩
  intro ⟨a, hb, hI⟩
  exact Bool.noConfusion ((hBr a hb).1.symm.trans hI)

/--
@provenance st_id="I-II.q17.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Electio", "SecundumQuid"]
@english_summary "Use in reason referring means to the end precedes command, whereas command precedes executive use in the commanded power."
-/
theorem thm_I_II_q17_a3 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ ur imp ue,
      M.ordoActusHumani ur = .ususInRationeReferente →
      M.ordoActusHumani imp = .imperiumRationis →
      M.ordoActusHumani ue = .ususPotentiaeExecutivae →
      M.praeceditInOrdineActus ur imp ∧
      ¬ M.praeceditInOrdineActus imp ur ∧
      M.praeceditInOrdineActus imp ue ∧
      ¬ M.praeceditInOrdineActus ue imp) ∧
    ¬ (∃ ur imp, M.ordoActusHumani ur = .ususInRationeReferente ∧
        M.ordoActusHumani imp = .imperiumRationis ∧
        M.praeceditInOrdineActus imp ur) ∧
    DisputatioBijectivaArticuli M .q17_a3 := by
  rcases hB with ⟨_, h17, _, hDisp, _⟩
  rcases h17.2.2.1 with ⟨hOrd, ⟨_, _, ue0, _, _, hUe0⟩⟩
  exact ⟨hOrd,
    fun ⟨ur, imp, hUr, hImp, hRev⟩ => (hOrd ur imp ue0 hUr hImp hUe0).2.1 hRev,
    hDisp.2.2 .q17_a3 rfl⟩

/--
@provenance st_id="I-II.q17.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Command and the commanded act are one moral whole in unumInGenereMoris (simpliciter and secundumFormamEtMateriamActusHumani, denying secundumDiversasPotentias) while remaining really plural acts of diverse faculties (distinctioImperiiEtImperati.differensRatione c a and not idemRe c a)."
-/
theorem thm_I_II_q17_a4 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ c a, M.imperatActum c a →
      M.unumInGenereMoris.simpliciter (c, a) ∧
      M.unumInGenereMoris.secundumQuid .secundumFormamEtMateriamActusHumani (c, a) ∧
      ¬ M.unumInGenereMoris.secundumQuid .secundumDiversasPotentias (c, a) ∧
      M.distinctioImperiiEtImperati.differensRatione c a ∧
      ¬ M.distinctioImperiiEtImperati.idemRe c a) ∧
    (∃ c a, M.imperatActum c a) ∧
    ¬ (∃ c a, M.imperatActum c a ∧ M.distinctioImperiiEtImperati.idemRe c a) ∧
    DisputatioBijectivaArticuli M .q17_a4 := by
  rcases hB with ⟨_, h17, _, hDisp, hIP⟩
  have hBr := M.ip.bridge_ip_0162_imperium_unity_and_distinction hIP.2.1
  rcases h17.2.2.2.1 with ⟨hU, hEx⟩
  refine ⟨fun c a hIA =>
    let h := hU c a hIA
    let hD := hBr.1 M.distinctioImperiiEtImperati c a h.2.2.2.2.2.2 h.2.2.2.2.2.1
    ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, hD.2, hD.1⟩,
    hEx,
    fun ⟨c, a, hIA, hId⟩ => (hU c a hIA).2.2.2.2.2.2 hId,
    hDisp.2.2 .q17_a4 rfl⟩

/--
@provenance st_id="I-II.q17.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Natura", "ActusHumanus"]
@english_summary "Acts of the will in our power are subject to command, while an uncommanded first natural motion of the will halts infinite regress."
-/
theorem thm_I_II_q17_a5 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.estActusVoluntatisInPotestate a = true → M.imperariPred.simpliciter a) ∧
    (∀ a, M.estPrimusMotusNaturalisVoluntatis a = true → ¬ M.imperariPred.simpliciter a) ∧
    (∃ a0, M.estPrimusMotusNaturalisVoluntatis a0 = true ∧ ¬ M.imperariPred.simpliciter a0) ∧
    ¬ (∀ a, M.facultasActus a = .voluntas → M.imperariPred.simpliciter a) ∧
    DisputatioBijectivaArticuli M .q17_a5 := by
  rcases hB with ⟨_, h17, _, hDisp, _⟩
  rcases h17.2.2.2.2.1 with ⟨hPot, hPrim, ⟨_, a0, _, ha0⟩⟩
  exact ⟨fun a ha => (hPot a ha).2,
    fun a ha => (hPrim a ha).2,
    ⟨a0, ha0, (hPrim a0 ha0).2⟩,
    fun hAll => (hPrim a0 ha0).2 (hAll a0 (hPrim a0 ha0).1),
    hDisp.2.2 .q17_a5 rfl⟩

/--
@provenance st_id="I-II.q17.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "SecundumQuid", "Conveniens"]
@english_summary "Conditional guards estApprehensioEvidens (not commandable) vs estAssensusVoluntarius (commanded) plus total finite mappaDisputatioQ17A6 (3 OBJ, 2 RES, DirectResp OBJ_3 with explicit obj3 non-coverage and negative directResp guards on obj1, obj2)."
-/
theorem thm_I_II_q17_a6 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.facultasActus a = .ratio → M.estExercitiumRationis a →
      M.imperariPred.secundumQuid .secundumExercitiumActus a) ∧
    (∀ a, M.facultasActus a = .ratio → M.estApprehensioEvidens a →
      ¬ M.imperariPred.simpliciter a ∧
      ¬ M.imperariPred.secundumQuid .secundumAssensumEvidentem a) ∧
    (∀ a, M.facultasActus a = .ratio → M.estAssensusVoluntarius a →
      M.imperariPred.simpliciter a ∧
      M.imperariPred.secundumQuid .secundumAssensumNonEvidentem a) ∧
    ¬ (∃ a, M.facultasActus a = .ratio ∧ M.estApprehensioEvidens a ∧ M.imperariPred.simpliciter a) ∧
    M.mappaDisputatioQ17A6 .res1 = (.obj1, .refutatioPraemissae) ∧
    M.mappaDisputatioQ17A6 .res2 = (.obj2, .refutatioPraemissae) ∧
    (∀ r : ResponsioQ17A6, (M.mappaDisputatioQ17A6 r).1 ≠ .obj3) ∧
    M.directRespQ17A6 .obj3 = true ∧
    M.directRespQ17A6 .obj1 = false ∧
    M.directRespQ17A6 .obj2 = false := by
  rcases hB with ⟨_, h17, _, hDisp, _⟩
  rcases h17.2.2.2.2.2.1 with ⟨hExer, hEv, hVol, _, _⟩
  rcases hDisp.1 with ⟨m1, m2, hNo3, d3, d1, d2, _⟩
  exact ⟨hExer, hEv, hVol,
    fun ⟨a, hR, hE, hS⟩ => (hEv a hR hE).1 hS,
    m1, m2, hNo3, d3, d1, d2⟩

/--
@provenance st_id="I-II.q17.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Motus", "Virtus", "SecundumQuid", "Conveniens"]
@english_summary "The sensitive appetite is governed by reason under a politic and royal (not despotic) supremacy, admitting resistance via imagination or bodily passion."
-/
theorem thm_I_II_q17_a7 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.facultasActus a = .appetitusSensitivus →
      M.modusAppetitusActus a = .appetitusAnimalis) ∧
    M.principatusRationisSuper .appetitusSensitivus = some .politicusEtRegalis ∧
    M.principatusRationisSuper .appetitusSensitivus ≠ some .despoticus ∧
    (∃ aRes, M.facultasActus aRes = .appetitusSensitivus ∧
      M.potestResisterePerPassionesVelImaginationem aRes = true) ∧
    DisputatioBijectivaArticuli M .q17_a7 := by
  rcases hB with ⟨_, h17, _, hDisp, _⟩
  rcases h17.2.2.2.2.2.2.1 with ⟨hAn, hPol, hNotDesp, ⟨_, aRes, _, _, hFR, hRes, _, _⟩⟩
  exact ⟨hAn, hPol, hNotDesp, ⟨aRes, hFR, hRes⟩, hDisp.2.2 .q17_a7 rfl⟩

/--
@provenance st_id="I-II.q17.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Acts of the vegetal soul proceed from natural appetite without apprehension: command is denied both simpliciter and secundumQuid actusNaturalisSineApprehensione, while conceded secundumQuid actusPraeviusAutDispositioCorporis; Option-valued functional mappaDisputatioQ17A8 certifies all 5 active and 4 absent edges."
-/
theorem thm_I_II_q17_a8 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.facultasActus a = .animaVegetabilis →
      M.modusAppetitusActus a = .appetitusNaturalis ∧
      ¬ M.imperariPred.simpliciter a ∧
      ¬ M.imperariPred.secundumQuid .actusNaturalisSineApprehensione a ∧
      (M.habetDispositionemPraeviaCorporis a = true →
        M.imperariPred.secundumQuid .actusPraeviusAutDispositioCorporis a)) ∧
    ¬ (∃ a, M.facultasActus a = .animaVegetabilis ∧
        (M.imperariPred.simpliciter a ∨
         M.imperariPred.secundumQuid .actusNaturalisSineApprehensione a)) ∧
    M.mappaDisputatioQ17A8 .res1 .obj1 = some .refutatioPraemissae ∧
    M.mappaDisputatioQ17A8 .res2 .obj1 = some .distinctioSecundumQuid ∧
    M.mappaDisputatioQ17A8 .res2 .obj2 = some .distinctioSecundumQuid ∧
    M.mappaDisputatioQ17A8 .res2 .obj3 = some .distinctioSecundumQuid ∧
    M.mappaDisputatioQ17A8 .res3 .obj3 = some .refutatioPraemissae ∧
    M.mappaDisputatioQ17A8 .res1 .obj2 = none ∧
    M.mappaDisputatioQ17A8 .res1 .obj3 = none ∧
    M.mappaDisputatioQ17A8 .res3 .obj1 = none ∧
    M.mappaDisputatioQ17A8 .res3 .obj2 = none := by
  rcases hB with ⟨_, h17, _, hDisp, _⟩
  rcases h17.2.2.2.2.2.2.2.1 with ⟨hVeg, _⟩
  rcases hDisp.2.1 with ⟨e1, e21, e22, e23, e3, n12, n13, n31, n32, _⟩
  refine ⟨hVeg, ?_, e1, e21, e22, e23, e3, n12, n13, n31, n32⟩
  intro ⟨a, hF, hOr⟩
  rcases hOr with hS | hN
  · exact (hVeg a hF).2.1 hS
  · exact (hVeg a hF).2.2.1 hN

/--
@provenance st_id="I-II.q17.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Motus", "SecundumQuid"]
@english_summary "External bodily members are characterized as organs of the soul's motive power (organumPotentiaeMotivae) without forcing ModusPrincipatus.despoticus: unimpeded voluntary movements (motusVoluntariusMembri and not impedimentumOrgani) are commanded simpliciter, whereas involuntary or corporally impeded movements are strictly denied command simpliciter."
-/
theorem thm_I_II_q17_a9 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ m, M.organumPotentiaeMotivae m →
      M.motusVoluntariusMembri m → ¬ M.impedimentumOrgani m →
      M.imperariPred.simpliciter m) ∧
    (∀ m, M.organumPotentiaeMotivae m →
      (¬ M.motusVoluntariusMembri m ∨ M.impedimentumOrgani m) →
      ¬ M.imperariPred.simpliciter m) ∧
    (∃ m, M.organumPotentiaeMotivae m ∧ M.motusVoluntariusMembri m ∧ ¬ M.impedimentumOrgani m ∧
      M.imperariPred.simpliciter m) ∧
    ¬ (∃ m, M.organumPotentiaeMotivae m ∧
        (¬ M.motusVoluntariusMembri m ∨ M.impedimentumOrgani m) ∧
        M.imperariPred.simpliciter m) ∧
    DisputatioBijectivaArticuli M .q17_a9 := by
  rcases hB with ⟨_, h17, _, hDisp, _⟩
  rcases h17.2.2.2.2.2.2.2.2 with ⟨_, hCmd, hExcl, ⟨mV, _, hOrgV, hVolV, hNoImpV, _, _⟩⟩
  exact ⟨hCmd, hExcl,
    ⟨mV, hOrgV, hVolV, hNoImpV, hCmd mV hOrgV hVolV hNoImpV⟩,
    fun ⟨m, hOrg, hDisj, hSimp⟩ => hExcl m hOrg hDisj hSimp,
    hDisp.2.2 .q17_a9 rfl⟩

/--
@provenance st_id="I-II.q18.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ens", "Esse", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Every actual action has goodness secundum quid insofar as it possesses esse, yet a human action lacking due fullness of being is evil and not good simpliciter."
-/
theorem thm_I_II_q18_a1 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.habetEsseActualeActus a = true →
      M.bonitasPred.secundumQuid .secundumEsseActuale a) ∧
    (∃ aMal, M.genusActus aMal = .actusHumanus ∧
      M.bonitasPred.secundumQuid .secundumEsseActuale aMal ∧
      M.malitiaPred.simpliciter aMal ∧ ¬ M.bonitasPred.simpliciter aMal) ∧
    ¬ (∀ a, M.genusActus a = .actusHumanus → M.bonitasPred.simpliciter a) ∧
    DisputatioBijectivaArticuli M .q18_a1 := by
  rcases hB with ⟨_, _, h18, hDisp, _⟩
  rcases h18.1 with ⟨hEsse, _, ⟨aMal, hGen, hEs, hMal, hNBon⟩⟩
  exact ⟨hEsse,
    ⟨aMal, hGen, hEsse aMal hEs, hMal, hNBon⟩,
    fun hAll => hNBon (hAll aMal hGen),
    hDisp.2.2 .q18_a1 rfl⟩

/--
@provenance st_id="I-II.q18.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Conveniens", "Ratio", "SecundumQuid"]
@english_summary "Primary moral goodness or malice of a human action derives from its object according to conformity or repugnance to reason."
-/
theorem thm_I_II_q18_a2 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.conditioObiectiActus a = .conveniensRationi →
      M.bonitasPred.secundumQuid .secundumObiectum a ∧
      ¬ M.malitiaPred.secundumQuid .secundumObiectum a) ∧
    (∀ a, M.conditioObiectiActus a = .repugnansRationi →
      M.malitiaPred.secundumQuid .secundumObiectum a ∧
      ¬ M.bonitasPred.secundumQuid .secundumObiectum a) ∧
    ¬ (∃ a, M.conditioObiectiActus a = .repugnansRationi ∧
        M.bonitasPred.secundumQuid .secundumObiectum a) ∧
    DisputatioBijectivaArticuli M .q18_a2 := by
  rcases hB with ⟨_, _, h18, hDisp, _⟩
  rcases h18.2.1 with ⟨hConv, hRep⟩
  exact ⟨hConv, hRep,
    fun ⟨a, hR, hB0⟩ => (hRep a hR).2 hB0,
    hDisp.2.2 .q18_a2 rfl⟩

/--
@provenance st_id="I-II.q18.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Substantia", "Accidens", "ActusHumanus", "SecundumQuid"]
@english_summary "Analogously to inhering accidents perfecting or marring a substance, a defective circumstance renders a human action evil."
-/
theorem thm_I_II_q18_a3 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.ontologia.gradus (M.circumstantiaEntitasQ18 a) = .accidensInhaerens ∧
      M.ontologia.aptitudoAdSubiectum (M.circumstantiaEntitasQ18 a) ∧
      M.ontologia.inhaerentiaActualis (M.circumstantiaEntitasQ18 a)) ∧
    (∀ a, M.genusActus a = .actusHumanus → M.circumstantiaeDebitae a = false →
      M.malitiaPred.simpliciter a ∧ ¬ M.bonitasPred.simpliciter a) ∧
    ¬ (∃ a, M.genusActus a = .actusHumanus ∧ M.circumstantiaeDebitae a = false ∧
        M.bonitasPred.simpliciter a) ∧
    DisputatioBijectivaArticuli M .q18_a3 := by
  rcases hB with ⟨_, _, h18, hDisp, _⟩
  rcases h18.2.2.1 with ⟨hAcc, hDef⟩
  exact ⟨fun a =>
      let hg := hAcc a
      ⟨hg, M.ontologia.accidens_aptitudo _ (Or.inl hg), M.ontologia.inhaerens_actualis _ hg⟩,
    fun a hG hF => ⟨(hDef a hG hF).2.1, (hDef a hG hF).2.2⟩,
    fun ⟨a, hG, hF, hB0⟩ => (hDef a hG hF).2.2 hB0,
    hDisp.2.2 .q18_a3 rfl⟩

/--
@provenance st_id="I-II.q18.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Esse", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Full De Morgan biconditionals for bonum ex integra causa, malum ex quocumque defectu tied directly to bonitasPred.simpliciter and malitiaPred.simpliciter across object, due circumstances, and end."
-/
theorem thm_I_II_q18_a4 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.genusActus a = .actusHumanus →
      (M.bonitasPred.simpliciter a ↔
        (M.conditioObiectiActus a ≠ .repugnansRationi ∧
         M.circumstantiaeDebitae a = true ∧
         M.finisDebitus a = true))) ∧
    (∀ a, M.genusActus a = .actusHumanus →
      (M.malitiaPred.simpliciter a ↔
        (M.conditioObiectiActus a = .repugnansRationi ∨
         M.circumstantiaeDebitae a = false ∨
         M.finisDebitus a = false))) ∧
    ¬ (∃ a, M.genusActus a = .actusHumanus ∧ M.bonitasPred.simpliciter a ∧
        (M.conditioObiectiActus a = .repugnansRationi ∨
         M.circumstantiaeDebitae a = false ∨
         M.finisDebitus a = false)) ∧
    DisputatioBijectivaArticuli M .q18_a4 := by
  rcases hB with ⟨_, _, h18, hDisp, _⟩
  rcases h18.2.2.2.1 with ⟨_, _, hBonIff, hMalIff⟩
  refine ⟨hBonIff, hMalIff, ?_, hDisp.2.2 .q18_a4 rfl⟩
  intro ⟨a, hG, hBon, hDef⟩
  have hInt := (hBonIff a hG).mp hBon
  rcases hDef with hO | hC | hF
  · exact hInt.1 hO
  · exact Bool.noConfusion (hC.symm.trans hInt.2.1)
  · exact Bool.noConfusion (hF.symm.trans hInt.2.2)

/--
@provenance st_id="I-II.q18.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "Conveniens"]
@english_summary "Human actions are specified as morally good or evil by their object's conformity or repugnance to reason, and both good-in-species and evil-in-species human actions exist."
-/
theorem thm_I_II_q18_a5 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, (M.qualitasSpecieiExObiecto a = .bonum ↔ M.conditioObiectiActus a = .conveniensRationi) ∧
      (M.qualitasSpecieiExObiecto a = .malum ↔ M.conditioObiectiActus a = .repugnansRationi)) ∧
    (∃ aB aM, M.qualitasSpecieiExObiecto aB = .bonum ∧ M.qualitasSpecieiExObiecto aM = .malum) ∧
    ¬ (∀ a, M.qualitasSpecieiExObiecto a = .indifferens) ∧
    DisputatioBijectivaArticuli M .q18_a5 := by
  rcases hB with ⟨_, _, h18, hDisp, _⟩
  rcases h18.2.2.2.2.1 with ⟨hIff, ⟨aB, aM, _, hB0, _, hM0⟩⟩
  refine ⟨fun a => ⟨(hIff a).1, (hIff a).2.1⟩, ⟨aB, aM, hB0, hM0⟩, ?_, hDisp.2.2 .q18_a5 rfl⟩
  intro hAll
  exact QualitasMoralis.noConfusion (hB0.symm.trans (hAll aB))

/--
@provenance st_id="I-II.q18.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "UltimusFinis", "Ratio"]
@english_summary "Functional identity obiectumActus (actusInteriorVoluntatis a) = finisActus a combined with explicit speciesFormalis (from speciesExFine) vs speciesMaterialis (from speciesExObiecto)."
-/
theorem thm_I_II_q18_a6 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.obiectumActus (M.actusInteriorVoluntatis a) = M.finisActus a) ∧
    (∀ a, M.speciesExFine a = M.speciesExObiecto (M.actusInteriorVoluntatis a)) ∧
    (∀ a, M.estActusExteriorImperatus a = true →
      M.speciesFormalis a (M.speciesExFine a) ∧
      M.speciesMaterialis a (M.speciesExObiecto a)) ∧
    (∃ a, M.estActusExteriorImperatus a = true ∧ M.speciesExFine a ≠ M.speciesExObiecto a) ∧
    ¬ (∀ a, M.estActusExteriorImperatus a = true → M.speciesExFine a = M.speciesExObiecto a) ∧
    DisputatioBijectivaArticuli M .q18_a6 := by
  rcases hB with ⟨_, _, h18, hDisp, _⟩
  rcases h18.2.2.2.2.2.1 with ⟨hObj, hSpEq, hFM, ⟨a0, hExt0, hNe0⟩⟩
  exact ⟨hObj, hSpEq, hFM, ⟨a0, hExt0, hNe0⟩,
    fun hAll => hNe0 (hAll a0 hExt0),
    hDisp.2.2 .q18_a6 rfl⟩

/--
@provenance st_id="I-II.q18.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "ActusHumanus"]
@english_summary "When the exterior object is ordered perSe to the end, speciesExObiecto is contained under speciesExFine as under a more general genus (contineturSubGenere (speciesExObiecto a) (speciesExFine a)); when ordered perAccidens, neither species is contained under the other."
-/
theorem thm_I_II_q18_a7 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.estActusExteriorImperatus a = true → M.relatioObiectiAdFinem a = .perSe →
      M.contineturSubGenere (M.speciesExObiecto a) (M.speciesExFine a) ∧
      ¬ M.contineturSubGenere (M.speciesExFine a) (M.speciesExObiecto a)) ∧
    (∀ a, M.estActusExteriorImperatus a = true → M.relatioObiectiAdFinem a = .perAccidens →
      ¬ M.contineturSubGenere (M.speciesExObiecto a) (M.speciesExFine a) ∧
      ¬ M.contineturSubGenere (M.speciesExFine a) (M.speciesExObiecto a)) ∧
    ¬ (∃ a, M.estActusExteriorImperatus a = true ∧ M.relatioObiectiAdFinem a = .perSe ∧
        ¬ M.contineturSubGenere (M.speciesExObiecto a) (M.speciesExFine a)) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    DisputatioBijectivaArticuli M .q18_a7 := by
  rcases hB with ⟨_, _, h18, hDisp, hIP⟩
  have hSp := M.ip.bridge_ip_0165_specification_and_causalitas hIP.2.2.2.2
  rcases h18.2.2.2.2.2.2.1 with ⟨hPS, hPA, _⟩
  exact ⟨hPS, hPA,
    fun ⟨a, hExt, hRel, hNSub⟩ => hNSub (hPS a hExt hRel).1,
    hSp.1,
    hDisp.2.2 .q18_a7 rfl⟩

/--
@provenance st_id="I-II.q18.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "SecundumQuid"]
@english_summary "There exist human actions indifferent in their species whose objects are neutral to the order of reason."
-/
theorem thm_I_II_q18_a8 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∃ a, M.genusActus a = .actusHumanus ∧
      M.conditioObiectiActus a = .neuterAdRationem ∧
      M.qualitasSpecieiExObiecto a = .indifferens) ∧
    ¬ (∀ a, M.genusActus a = .actusHumanus → M.qualitasSpecieiExObiecto a ≠ .indifferens) ∧
    DisputatioBijectivaArticuli M .q18_a8 := by
  rcases hB with ⟨_, _, h18, hDisp, _⟩
  rcases h18.2.2.2.2.2.2.2.1 with ⟨a0, hG, hN, hI⟩
  exact ⟨⟨a0, hG, hN, hI⟩,
    fun hAll => hAll a0 hG hI,
    hDisp.2.2 .q18_a8 rfl⟩

/--
@provenance st_id="I-II.q18.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Circumstantia", "UltimusFinis"]
@english_summary "No individual deliberate actusHumanus is morally indifferent (every concrete deliberate act is either good or evil), whereas a non-deliberate actusHominis may be morally indifferent."
-/
theorem thm_I_II_q18_a9 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.genusActus a = .actusHumanus →
      M.qualitasIndividuiActus a ≠ .indifferens ∧
      (M.bonitasPred.simpliciter a ∨ M.malitiaPred.simpliciter a)) ∧
    (∃ aHom, M.genusActus aHom = .actusHominis ∧
      M.qualitasIndividuiActus aHom = .indifferens) ∧
    ¬ (∃ a, M.genusActus a = .actusHumanus ∧ M.qualitasIndividuiActus a = .indifferens) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    DisputatioBijectivaArticuli M .q18_a9 := by
  rcases hB with ⟨_, _, h18, hDisp, hIP⟩
  have hG := M.ip.bridge_ip_0164_integra_causa_and_genus_actus hIP.2.2.2.1
  rcases h18.2.2.2.2.2.2.2.2.1 with ⟨hHum, ⟨aHom, hGH, hIH, _, _⟩⟩
  exact ⟨fun a ha => ⟨(hHum a ha).1, (hHum a ha).2.1⟩,
    ⟨aHom, hGH, hIH⟩,
    fun ⟨a, ha, hI⟩ => (hHum a ha).1 hI,
    hG.1,
    hDisp.2.2 .q18_a9 rfl⟩

/--
@provenance st_id="I-II.q18.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Ratio", "ActusHumanus"]
@english_summary "A circumstance places a moral action in a new species of good or evil iff it introduces a special new order of conformity or repugnance to reason."
-/
theorem thm_I_II_q18_a10 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.circumstantiaConstituitNovamSpeciem a ↔
      M.conditioCircumstantiaeActus a = .mutatOrdinemRationisSpecialem) ∧
    (∃ a, M.circumstantiaConstituitNovamSpeciem a) ∧
    ¬ (∀ a, ¬ M.circumstantiaConstituitNovamSpeciem a) ∧
    DisputatioBijectivaArticuli M .q18_a10 := by
  rcases hB with ⟨_, _, h18, hDisp, _⟩
  rcases h18.2.2.2.2.2.2.2.2.2.1 with ⟨hIff, ⟨a0, ha0⟩⟩
  exact ⟨hIff, ⟨a0, ha0⟩, fun hNone => hNone a0 ha0, hDisp.2.2 .q18_a10 rfl⟩

/--
@provenance st_id="I-II.q18.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Ratio", "Virtus", "Habitus", "ActusHumanus"]
@english_summary "Not every circumstance augmenting moral goodness or malice changes the moral species; quantitative intensification within the same order of reason leaves species unchanged."
-/
theorem thm_I_II_q18_a11 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∃ aAug, M.circumstantiaAugetGradum aAug = true ∧
      M.conditioCircumstantiaeActus aAug = .augetQuantitatemTantum ∧
      ¬ M.circumstantiaConstituitNovamSpeciem aAug) ∧
    ¬ (∀ a, M.circumstantiaAugetGradum a = true → M.circumstantiaConstituitNovamSpeciem a) ∧
    DisputatioBijectivaArticuli M .q18_a11 := by
  rcases hB with ⟨_, _, h18, hDisp, _⟩
  rcases h18.2.2.2.2.2.2.2.2.2.2 with ⟨aAug, hAug, hCond, hNSp⟩
  exact ⟨⟨aAug, hAug, hCond, hNSp⟩,
    fun hAll => hNSp (hAll aAug hAug),
    hDisp.2.2 .q18_a11 rfl⟩

end FormalSumma.Adjudicated.I_II_Q16_Q18_DeActibusHumanis
