import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw

/-!
BlindB specification-only Lean 4 module for `I_II_Q16_Q18_DeActibusHumanis`
(ST I-II qq. 16-18: De usu, De imperio, De bonitate et malitia humanorum actuum).
Register: `S3_ACTION_LAW_VIRTUE` | Authorship: `AUTHENTIC_ST` | Articles: 24.
Non-bijective Disputatio articles explicitly encoded: `I-II.q17.a6`, `I-II.q17.a8`.
-/
namespace FormalSumma.BlindB.I_II_Q16_Q18_DeActibusHumanis

open FormalSumma.Kernel

/-- Respects qualifying whether use (`usus`) belongs to irrational animals (`ST I-II, q. 16, a. 2`). -/
inductive RespectusUsus where
  | actusPropriusCumCognitioneOrdinis
  | instinctusNaturalisQuasiInstrumentum
  deriving DecidableEq, Repr

/-- Respects qualifying whether use regards an end (`ST I-II, q. 16, a. 3`). -/
inductive RespectusFinis where
  | finisIntermediusAdUlteriorem
  | finisUltimusPerSe
  deriving DecidableEq, Repr

/-- Twofold relation of the will to the thing willed (`ST I-II, q. 16, a. 4`). -/
inductive HabitudoVoluntatis where
  | proportioInternaAdRem
  | realisAssecutioVelExsecutio
  deriving DecidableEq, Repr

/-- Two senses of `usus` compared to `imperium` (`ST I-II, q. 17, a. 3`). -/
inductive RatioUsusAdImperium where
  | ususInRationeReferente
  | ususPotentiaeExsecutivae
  deriving DecidableEq, Repr

/-- Respects in which command and the commanded act are one or distinct (`ST I-II, q. 17, a. 4`). -/
inductive RespectusUnitatisImperii where
  | secundumFormamEtMateriamActusHumani
  | secundumDiversasPotentias
  deriving DecidableEq, Repr

/-- Aspect of an act of reason with respect to command (`ST I-II, q. 17, a. 6`). -/
inductive ActusRationisAspectus where
  | quoadExercitium
  | quoadObiectumNecessarium
  | quoadObiectumContingens
  deriving DecidableEq, Repr

/-- Mode of governance exercised by reason over subordinate powers (`ST I-II, q. 17, a. 7 & a. 9`). -/
inductive ModusRegiminis where
  | despoticus
  | politicusEtRegalis
  deriving DecidableEq, Repr

/-- Qualification for vegetative acts relative to command (`ST I-II, q. 17, a. 8`). -/
inductive RespectusVegetabilis where
  | actusNaturalisSineApprehensione
  | actusPraeviusAutDispositioCorporis
  deriving DecidableEq, Repr

/-- Respects of goodness in human actions (`ST I-II, q. 18, a. 1`). -/
inductive RespectusBonitatis where
  | secundumEsse
  | secundumPlenitudinemDebitam
  deriving DecidableEq, Repr

/-- Sources of moral goodness or evil (`ST I-II, q. 18, aa. 2-4`). -/
inductive FonsBonitatis where
  | exObiecto
  | exCircumstantia
  | exFine
  deriving DecidableEq, Repr

/-- Moral qualification of an action or source (`ST I-II, q. 18, aa. 1-11`). -/
inductive QualitasMoralis where
  | bonum
  | malum
  | indifferens
  deriving DecidableEq, Repr

/-- Conformity of an action's object to the order of reason (`ST I-II, q. 18, aa. 5 & 8`). -/
inductive RationabilitasActus where
  | congruensRationi
  | repugnansRationi
  | neutrumAdRationem
  deriving DecidableEq, Repr

/-- Effect of a circumstance on moral species vs degree (`ST I-II, q. 18, aa. 10-11`). -/
inductive ConditioCircumstantiae where
  | mutatOrdineRationis
  | augetQuantitatemTantum
  deriving DecidableEq, Repr

/-- Disputatio relation kinds matching the packet map. -/
inductive DisputatioLinkKind where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Objections of `I-II.q17.a6` (3 OBJ, non-bijective: `obj3` answered directly in `respondeo`). -/
inductive Obj_I_II_q17_a6 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Replies of `I-II.q17.a6` (2 RES: `res1 -> obj1`, `res2 -> obj2`). -/
inductive Res_I_II_q17_a6 where
  | res1
  | res2
  deriving DecidableEq, Repr

/-- Objections of `I-II.q17.a8` (3 OBJ, non-bijective many-to-many map). -/
inductive Obj_I_II_q17_a8 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Replies of `I-II.q17.a8` (3 RES: `res2` maps to all three objections). -/
inductive Res_I_II_q17_a8 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Specification interface for ST I-II qq. 16-18 parameterized by carrier `U : Type`. -/
structure SpecI_II_Q16_Q18_DeActibusHumanis (U : Type) where
  genusActus                          : U → GenusActus
  estAgens                            : U → Prop
  estAnimalRationale                  : U → Prop
  estBrutumAnimal                     : U → Prop
  estActus                            : U → Prop
  estActusVoluntatis                  : U → Prop
  estActusRationis                    : U → Prop
  estActusAppetitusSensitivi          : U → Prop
  estActusAnimaeVegetabilis           : U → Prop
  estActusMembriExterioris            : U → Prop
  estActusInteriorVoluntatis          : U → Prop
  estActusExterior                    : U → Prop
  estUsus                             : U → Prop
  estElectio                          : U → Prop
  estImperium                         : U → Prop
  estFruitio                          : U → Prop
  estPotentiaExsecutiva               : U → Prop
  estFinis                            : U → Prop
  estUltimusFinis                     : U → Prop
  estAdFinem                          : U → Prop
  estObiectum                         : U → Prop
  estCircumstantia                    : U → Prop
  esseActus                           : U → Esse U
  naturaAgentis                       : U → Natura U
  ratioDistinctiva                    : U → Ratio
  applicatAdOperationem               : U → U → U → Prop
  movetUtPrimusMotor                  : U → U → Prop
  dirigitUtRatio                      : U → U → Prop
  exsequiturUtPotentia                : U → U → Prop
  cognoscitProportionemAdFinem        : U → Prop
  ususCompetit                        : QualifiedPred U RespectusUsus
  utitur                              : U → U → Prop
  fruitur                             : U → U → Prop
  ususFinisSecundumQuid               : QualifiedPred U RespectusFinis
  praeceditInOrdine                   : U → U → Prop
  habitudoVoluntatis                  : U → U → HabitudoVoluntatis → Prop
  imperiumEstEssentialiterRationis    : U → Prop
  praesupponitActumVoluntatis         : U → Prop
  habetVimMotivamExVoluntate          : U → Prop
  ordinatCumMotuIntimationis          : U → Prop
  pertinetImperium                    : U → Prop
  imperiumPraeceditUsum               : RatioUsusAdImperium → U → U → Prop
  distinctioImperiiEtImperati         : DistinctioReEtRatione U
  unitateImperiiEtImperati            : QualifiedPred (U × U) RespectusUnitatisImperii
  habetRelationemMateriaeAdFormam     : U → U → Prop
  inPotestateNostra                   : U → Prop
  estPrimusMotusVoluntatisNaturalis   : U → Prop
  imperatur                           : U → Prop
  imperaturActusRationis              : ActusRationisAspectus → U → Prop
  imperaturSecundumRegimen            : U → ModusRegiminis → Prop
  potestResistereRationi              : U → Prop
  exAppetituNaturaliSineApprehensione : U → Prop
  imperaturVegetabile                 : QualifiedPred U RespectusVegetabilis
  estOperatioOrganicaVoluntaria       : U → Prop
  impediturCorporaliter               : U → Prop
  disputatio_q17_a6                   : Res_I_II_q17_a6 → Obj_I_II_q17_a6 → DisputatioLinkKind → Prop
  directResp_q17_a6                   : Obj_I_II_q17_a6 → Prop
  disputatio_q17_a8                   : Res_I_II_q17_a8 → Obj_I_II_q17_a8 → DisputatioLinkKind → Prop
  habetEsse                           : Esse U → Prop
  bonitasActus                        : QualifiedPred U RespectusBonitatis
  malitiaActus                        : U → Prop
  plenitudoEssendiDebita              : U → Prop
  qualitasActus                       : U → QualitasMoralis
  qualitasExFonte                     : U → FonsBonitatis → QualitasMoralis
  obiectumActus                       : U → U
  finisActus                          : U → U
  circumstantiaActus                  : U → U → Prop
  ratioObiecti                        : U → RationabilitasActus
  speciesExObiecto                    : U → U → Prop
  speciesExFine                       : U → U → Prop
  speciesFormalis                     : U → U → Prop
  speciesMaterialis                   : U → U → Prop
  actusExteriorSubInteriori           : U → U → Prop
  ordinatioObiectiAdFinem             : U → U → CausalitasModus
  subsumiturUtSubGenere               : U → U → Prop
  indifferensInSpecie                 : U → Prop
  indifferensInIndividuo              : U → Prop
  ordinatusAdFinemDebitum             : U → Prop
  conditioCircumstantiae              : U → U → ConditioCircumstantiae
  augetBonitatemVelMalitiam           : U → U → Prop
  constituitNovamSpeciem              : U → U → Prop

/--
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "ActusVoluntatis", "ActusHumanus", "Ratio", "Motus"]
@english_summary "Use (usus) implies the application of a thing to an operation; it belongs primarily to the will as first mover, to reason as directing, and to the other powers as executing."
-/
def thesis_I_II_q16_a1 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  ∀ u, S.estUsus u →
    (∃ a r op, S.applicatAdOperationem a r op) ∧
    S.estActusVoluntatis u ∧
    (∃ e, S.estPotentiaExsecutiva e ∧ S.movetUtPrimusMotor u e ∧ S.exsequiturUtPotentia e u) ∧
    (∀ rt, S.dirigitUtRatio rt u → S.estActusRationis rt)

/--
@provenance st_id="I-II.q16.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "Simpliciter", "SecundumQuid", "Ratio", "Natura"]
@english_summary "Because proper use requires knowing the proportion of means to an end, it belongs simpliciter only to rational animals and not to irrational animals, which act by natural instinct."
-/
def thesis_I_II_q16_a2 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ x, S.estAnimalRationale x →
    S.cognoscitProportionemAdFinem x ∧
    S.ususCompetit.simpliciter x) ∧
  (∀ b, S.estBrutumAnimal b →
    ¬ S.cognoscitProportionemAdFinem b ∧
    ¬ S.ususCompetit.simpliciter b ∧
    ¬ S.ususCompetit.secundumQuid .actusPropriusCumCognitioneOrdinis b ∧
    S.ususCompetit.secundumQuid .instinctusNaturalisQuasiInstrumentum b)

/--
@provenance st_id="I-II.q16.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "UltimusFinis", "Fruitio", "Simpliciter", "SecundumQuid"]
@english_summary "Use applies properly to things directed to an end, not to the ultimate end itself (which is enjoyed rather than used); only subordinate ends can be used as ordered to a further end."
-/
def thesis_I_II_q16_a3 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ u x, S.estUsus u → S.utitur u x →
    S.estAdFinem x ∧ ¬ S.estUltimusFinis x) ∧
  (∀ f, S.estUltimusFinis f →
    ¬ S.ususFinisSecundumQuid.simpliciter f ∧
    ¬ S.ususFinisSecundumQuid.secundumQuid .finisUltimusPerSe f ∧
    (∃ fr, S.estFruitio fr ∧ S.fruitur fr f)) ∧
  (∀ m, S.estFinis m → ¬ S.estUltimusFinis m → S.estAdFinem m →
    S.ususFinisSecundumQuid.secundumQuid .finisIntermediusAdUlteriorem m)

/--
@provenance st_id="I-II.q16.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "Electio", "ActusHumanus", "Motus"]
@english_summary "Choice terminates in the will's internal proportion to the means, whereas use applies the executive power to obtain or carry out the thing willed; therefore choice precedes use and use does not precede choice."
-/
def thesis_I_II_q16_a4 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  ∀ e u r, S.estElectio e → S.estUsus u →
    S.habitudoVoluntatis e r .proportioInternaAdRem →
    S.habitudoVoluntatis u r .realisAssecutioVelExsecutio →
    S.praeceditInOrdine e u ∧ ¬ S.praeceditInOrdine u e

/--
@provenance st_id="I-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "ActusVoluntatis", "Motus"]
@english_summary "Command is essentially an act of reason ordering with a motion of intimation, yet it presupposes an act of the will from which it derives its motive force."
-/
def thesis_I_II_q17_a1 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  ∀ c, S.estImperium c →
    S.imperiumEstEssentialiterRationis c ∧
    S.estActusRationis c ∧
    S.ordinatCumMotuIntimationis c ∧
    S.praesupponitActumVoluntatis c ∧
    S.habetVimMotivamExVoluntate c

/--
@provenance st_id="I-II.q17.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Natura"]
@english_summary "Command directs someone to act through a motion of intimation, which is proper to reason; hence command does not belong to irrational animals."
-/
def thesis_I_II_q17_a2 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ x, S.estAnimalRationale x → S.pertinetImperium x) ∧
  (∀ b, S.estBrutumAnimal b → ¬ S.pertinetImperium b)

/--
@provenance st_id="I-II.q17.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "Imperium", "Electio", "Ratio"]
@english_summary "Use as in the reason referring the means to the end precedes choice and command, whereas use applying the executive power follows command."
-/
def thesis_I_II_q17_a3 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  ∀ c u, S.estImperium c → S.estUsus u →
    S.imperiumPraeceditUsum .ususPotentiaeExsecutivae c u ∧
    S.praeceditInOrdine c u ∧
    ¬ S.imperiumPraeceditUsum .ususInRationeReferente c u

/--
@provenance st_id="I-II.q17.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "ActusHumanus", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Command and the commanded act are one human act simpliciter as form and matter of one whole, yet distinct secundum quid as operations of diverse powers."
-/
def thesis_I_II_q17_a4 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  ∀ c a, S.estImperium c → S.estActus a → S.habetRelationemMateriaeAdFormam a c →
    S.unitateImperiiEtImperati.simpliciter (c, a) ∧
    S.unitateImperiiEtImperati.secundumQuid .secundumFormamEtMateriamActusHumani (c, a) ∧
    S.distinctioImperiiEtImperati.idemRe c a ∧
    S.distinctioImperiiEtImperati.differensRatione c a ∧
    ¬ S.unitateImperiiEtImperati.secundumQuid .secundumDiversasPotentias (c, a)

/--
@provenance st_id="I-II.q17.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "ActusVoluntatis", "Ratio", "ActusHumanus"]
@english_summary "An act of the will that is in our power can be commanded by reason reflecting upon it, while the first natural motion of the will is uncommanded so as to avoid infinite regress."
-/
def thesis_I_II_q17_a5 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ v, S.estActusVoluntatis v → S.inPotestateNostra v →
    ¬ S.estPrimusMotusVoluntatisNaturalis v → S.imperatur v) ∧
  (∀ v0, S.estActusVoluntatis v0 → S.estPrimusMotusVoluntatisNaturalis v0 →
    ¬ S.imperatur v0)

/--
@provenance st_id="I-II.q17.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "ActusHumanus", "SecundumQuid"]
@english_summary "Reason reflects on itself and its act can be commanded quoad exercitium and quoad obiectum for non-necessitating truths, but not quoad obiectum for truths necessitating assent. Non-bijective Disputatio: res1->obj1 and res2->obj2 refute premises, while obj3 has no RES and is answered directly in the respondeo."
-/
def thesis_I_II_q17_a6 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ r, S.estActusRationis r →
    S.imperaturActusRationis .quoadExercitium r ∧
    ¬ S.imperaturActusRationis .quoadObiectumNecessarium r ∧
    S.imperaturActusRationis .quoadObiectumContingens r) ∧
  S.disputatio_q17_a6 .res1 .obj1 .refutedPremise ∧
  S.disputatio_q17_a6 .res2 .obj2 .refutedPremise ∧
  (∀ res, ¬ ∃ k, S.disputatio_q17_a6 res .obj3 k) ∧
  S.directResp_q17_a6 .obj3

/--
@provenance st_id="I-II.q17.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "SecundumQuid", "Motus"]
@english_summary "The sensitive appetite is commanded by reason not despotically but politically and royally, since it also depends on bodily disposition and can resist reason."
-/
def thesis_I_II_q17_a7 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  ∀ p, S.estActusAppetitusSensitivi p →
    S.imperatur p ∧
    S.imperaturSecundumRegimen p .politicusEtRegalis ∧
    ¬ S.imperaturSecundumRegimen p .despoticus ∧
    S.potestResistereRationi p

/--
@provenance st_id="I-II.q17.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Acts of the vegetative soul proceed from natural appetite without apprehension and are not commanded simpliciter, though preceding animal acts or bodily dispositions may be ordered secundum quid. Non-bijective Disputatio: res1->obj1 (refuted), res2->obj1,obj2,obj3 (distinguished secundum quid), res3->obj3 (refuted)."
-/
def thesis_I_II_q17_a8 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ v, S.estActusAnimaeVegetabilis v →
    S.exAppetituNaturaliSineApprehensione v ∧
    ¬ S.imperatur v ∧
    ¬ S.imperaturVegetabile.simpliciter v ∧
    ¬ S.imperaturVegetabile.secundumQuid .actusNaturalisSineApprehensione v ∧
    S.imperaturVegetabile.secundumQuid .actusPraeviusAutDispositioCorporis v) ∧
  S.disputatio_q17_a8 .res1 .obj1 .refutedPremise ∧
  S.disputatio_q17_a8 .res2 .obj1 .distinguishedSecundumQuid ∧
  S.disputatio_q17_a8 .res2 .obj2 .distinguishedSecundumQuid ∧
  S.disputatio_q17_a8 .res2 .obj3 .distinguishedSecundumQuid ∧
  S.disputatio_q17_a8 .res3 .obj3 .refutedPremise

/--
@provenance st_id="I-II.q17.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "SecundumQuid", "Motus"]
@english_summary "Acts of external bodily members serving as voluntary organs of the motive power are commanded promptly (despotically) when unimpeded, whereas involuntary or bodily impeded movements are not commanded."
-/
def thesis_I_II_q17_a9 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ m, S.estActusMembriExterioris m → S.estOperatioOrganicaVoluntaria m →
    ¬ S.impediturCorporaliter m →
    S.imperatur m ∧ S.imperaturSecundumRegimen m .despoticus) ∧
  (∀ m, S.estActusMembriExterioris m →
    (¬ S.estOperatioOrganicaVoluntaria m ∨ S.impediturCorporaliter m) →
    ¬ S.imperatur m)

/--
@provenance st_id="I-II.q18.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Ens", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Goodness and being are convertible: every action has goodness secundum quid insofar as it has esse, yet an action lacking the fullness of being due to it is evil simpliciter."
-/
def thesis_I_II_q18_a1 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ a, S.estActus a → S.habetEsse (S.esseActus a) →
    S.bonitasActus.secundumQuid .secundumEsse a) ∧
  (∀ a, S.estActus a → (S.malitiaActus a ↔ ¬ S.plenitudoEssendiDebita a)) ∧
  (∀ a, S.estActus a → S.bonitasActus.simpliciter a →
    S.bonitasActus.secundumQuid .secundumPlenitudinemDebitam a ∧ S.qualitasActus a = .bonum) ∧
  (∃ a, S.estActus a ∧ S.genusActus a = .actusHumanus ∧
    S.malitiaActus a ∧ ¬ S.bonitasActus.simpliciter a ∧ S.qualitasActus a = .malum)

/--
@provenance st_id="I-II.q18.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Conveniens", "Esse"]
@english_summary "Just as natural things derive their first goodness from their form, human actions derive their first goodness or evil from their suitable or unsuitable object."
-/
def thesis_I_II_q18_a2 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  ∀ a, S.estActus a → S.genusActus a = .actusHumanus →
    S.estObiectum (S.obiectumActus a) ∧
    (S.qualitasExFonte a .exObiecto = .malum → S.malitiaActus a) ∧
    (S.qualitasExFonte a .exObiecto = .bonum → S.bonitasActus.secundumQuid .secundumEsse a)

/--
@provenance st_id="I-II.q18.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "Substantia", "ActusHumanus"]
@english_summary "Like superadded accidents completing natural perfection, circumstances add to the fullness of goodness or evil in a human action, and lacking a due circumstance renders an action evil."
-/
def thesis_I_II_q18_a3 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  ∀ a, S.estActus a → S.genusActus a = .actusHumanus →
    (∀ c, S.circumstantiaActus a c → S.estCircumstantia c) ∧
    (S.qualitasExFonte a .exCircumstantia = .malum → ¬ S.plenitudoEssendiDebita a ∧ S.malitiaActus a) ∧
    (S.bonitasActus.simpliciter a → S.qualitasExFonte a .exCircumstantia ≠ .malum)

/--
@provenance st_id="I-II.q18.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Esse", "Circumstantia", "Simpliciter"]
@english_summary "A human action derives goodness or evil from its end, and is good simpliciter only when integral across object, due circumstances, and good end; any defect renders it evil."
-/
def thesis_I_II_q18_a4 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  ∀ a, S.estActus a → S.genusActus a = .actusHumanus →
    S.estFinis (S.finisActus a) ∧
    (S.qualitasActus a = .bonum ↔
      S.qualitasExFonte a .exObiecto ≠ .malum ∧
      S.qualitasExFonte a .exCircumstantia ≠ .malum ∧
      S.qualitasExFonte a .exFine = .bonum) ∧
    (S.qualitasActus a = .malum ↔
      S.qualitasExFonte a .exObiecto = .malum ∨
      S.qualitasExFonte a .exCircumstantia = .malum ∨
      S.qualitasExFonte a .exFine = .malum)

/--
@provenance st_id="I-II.q18.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "Conveniens"]
@english_summary "Human actions derive their species from their object in relation to reason: objects consonant with reason constitute a good species, and those repugnant to reason constitute an evil species."
-/
def thesis_I_II_q18_a5 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ a, S.estActus a → S.genusActus a = .actusHumanus →
    (S.ratioObiecti (S.obiectumActus a) = .congruensRationi → S.qualitasExFonte a .exObiecto = .bonum) ∧
    (S.ratioObiecti (S.obiectumActus a) = .repugnansRationi → S.qualitasExFonte a .exObiecto = .malum)) ∧
  (∃ a1, S.estActus a1 ∧ S.genusActus a1 = .actusHumanus ∧ S.ratioObiecti (S.obiectumActus a1) = .congruensRationi) ∧
  (∃ a2, S.estActus a2 ∧ S.genusActus a2 = .actusHumanus ∧ S.ratioObiecti (S.obiectumActus a2) = .repugnansRationi)

/--
@provenance st_id="I-II.q18.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusVoluntatis", "Ratio"]
@english_summary "In a voluntary action composed of an interior act of the will and an exterior act, the moral species derives formally from the end (object of the interior act) and materially from the object of the exterior act."
-/
def thesis_I_II_q18_a6 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  ∀ ai ae, S.estActusInteriorVoluntatis ai → S.estActusExterior ae →
    S.actusExteriorSubInteriori ae ai →
    ∃ sF sO,
      S.speciesExFine ae sF ∧ S.speciesFormalis ae sF ∧
      S.speciesExObiecto ae sO ∧ S.speciesMaterialis ae sO

/--
@provenance st_id="I-II.q18.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "ActusHumanus"]
@english_summary "When the object of the exterior act is per se ordered to the end, the species from the end is contained under the species from the object as under a genus; when ordered per accidens, neither species is contained under the other as under a genus."
-/
def thesis_I_II_q18_a7 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  ∀ a sF sO, S.estActus a → S.speciesExFine a sF → S.speciesExObiecto a sO →
    (S.ordinatioObiectiAdFinem (S.obiectumActus a) (S.finisActus a) = .perSe →
      S.subsumiturUtSubGenere sF sO) ∧
    (S.ordinatioObiectiAdFinem (S.obiectumActus a) (S.finisActus a) = .perAccidens →
      ¬ S.subsumiturUtSubGenere sF sO ∧ ¬ S.subsumiturUtSubGenere sO sF)

/--
@provenance st_id="I-II.q18.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "SecundumQuid"]
@english_summary "There exist actions that are morally indifferent in their species, because their object includes nothing either consonant with or repugnant to the order of reason."
-/
def thesis_I_II_q18_a8 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ a, S.estActus a →
    (S.indifferensInSpecie a ↔
      S.ratioObiecti (S.obiectumActus a) = .neutrumAdRationem ∧
      S.qualitasExFonte a .exObiecto = .indifferens)) ∧
  (∃ a, S.estActus a ∧ S.indifferensInSpecie a)

/--
@provenance st_id="I-II.q18.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Ratio", "UltimusFinis"]
@english_summary "No individual deliberate human action (actus humanus) is morally indifferent: if ordered to a due end it is good, and if not it is evil; only non-deliberate acts (actus hominis) stand outside the moral genus."
-/
def thesis_I_II_q18_a9 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ a, S.estActus a → S.genusActus a = .actusHumanus →
    ¬ S.indifferensInIndividuo a ∧
    (S.ordinatusAdFinemDebitum a → S.qualitasActus a = .bonum) ∧
    (¬ S.ordinatusAdFinemDebitum a → S.qualitasActus a = .malum)) ∧
  (∃ h, S.estActus h ∧ S.genusActus h = .actusHominis ∧ S.indifferensInIndividuo h)

/--
@provenance st_id="I-II.q18.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Ratio", "ActusHumanus"]
@english_summary "A circumstance that introduces a special relation or repugnance to the order of reason becomes a condition of the object and constitutes a moral action in a new species of good or evil."
-/
def thesis_I_II_q18_a10 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ a c, S.estActus a → S.circumstantiaActus a c →
    S.conditioCircumstantiae a c = .mutatOrdineRationis →
    S.constituitNovamSpeciem a c) ∧
  (∃ a c, S.estActus a ∧ S.circumstantiaActus a c ∧
    S.conditioCircumstantiae a c = .mutatOrdineRationis ∧
    S.constituitNovamSpeciem a c)

/--
@provenance st_id="I-II.q18.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Ratio", "ActusHumanus"]
@english_summary "Not every circumstance that increases goodness or malice constitutes a new moral species: circumstances that only alter quantity or degree within the same order of reason do not change the species."
-/
def thesis_I_II_q18_a11 {U : Type} (S : SpecI_II_Q16_Q18_DeActibusHumanis U) : Prop :=
  (∀ a c, S.estActus a → S.circumstantiaActus a c →
    S.conditioCircumstantiae a c = .augetQuantitatemTantum →
    S.augetBonitatemVelMalitiam a c ∧ ¬ S.constituitNovamSpeciem a c) ∧
  ¬ (∀ a c, S.estActus a → S.circumstantiaActus a c →
    S.augetBonitatemVelMalitiam a c → S.constituitNovamSpeciem a c)

end FormalSumma.BlindB.I_II_Q16_Q18_DeActibusHumanis
