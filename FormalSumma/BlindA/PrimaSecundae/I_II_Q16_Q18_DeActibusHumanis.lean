import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="I-II.q16-q18" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Usus", "Imperium", "Electio", "Ratio", "Voluntas", "UltimusFinis", "Habitus", "Virtus", "Simpliciter", "SecundumQuid", "Ens", "Esse", "Substantia", "Accidens", "Motus", "Conveniens", "PerSe", "PerAccidens", "Natura", "Circumstantia"]
@english_summary "Pure specification-only BlindA formalization of Summa Theologiae I-II, qq. 16-18 (De usu, De imperio, De bonitate et malitia humanorum actuum in generali), comprising 24 articles including explicit non-bijective Disputatio encodings for I-II.q17.a6 and I-II.q17.a8."
-/

namespace FormalSumma.BlindA.I_II_Q16_Q18_DeActibusHumanis

open FormalSumma.Kernel

/-- Qualifying respects (*respectus*) for *usus* (`ST I-II, q. 16`). -/
inductive RespectusUsus where
  | secundumPropriamRationem
  | secundumInstinctumNaturalem
  | secundumFinemIntermedium
  | secundumOrdinationemRationis
  deriving DecidableEq, Repr

/-- Qualifying respects (*respectus*) for *imperium* (`ST I-II, q. 17`). -/
inductive RespectusImperii where
  | secundumOrdinationemRationis
  | secundumVirtutemMoventemVoluntatis
  | secundumUsusInRationeReferente
  | secundumUsusInPotentiaExecutiva
  | secundumTotumMorale
  | secundumPartesPotentiarum
  | secundumExercitiumActus
  | secundumAssensumEvidentem
  | secundumAssensumNonEvidentem
  | secundumDispositionemExteriorem
  | secundumImpedimentumOrgani
  deriving DecidableEq, Repr

/-- Qualifying respects (*respectus*) for moral goodness and malice (`ST I-II, q. 18`). -/
inductive RespectusBonitatis where
  | secundumEsseActuale
  | secundumPlenitudinemEssendi
  | secundumObiectum
  | secundumCircumstantiam
  | secundumFinem
  | secundumSpeciem
  | secundumIndividuum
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

/-- Rule mode distinguishing despotic from politic/royal governance (`ST I-II, q. 17, a. 7`). -/
inductive ModusPrincipatus where
  | despoticus
  | politicusEtRegalis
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

/-- Disputatio reply taxonomy used in explicit non-bijective *ad* maps. -/
inductive ModusResponsionis where
  | refutatioPraemissae
  | distinctioSecundumQuid
  | responsioDirectaInCorpore
  deriving DecidableEq, Repr

/-- Objections of `I-II.q17.a6` (3 objections, 2 *ad* replies, `obj3` answered directly in *respondeo*). -/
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

/-- Exact non-bijective *ad*-reply map for `I-II.q17.a6`: `[RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE]`. -/
def mappaDisputatioQ17A6 : ResponsioQ17A6 → ObiectioQ17A6 × ModusResponsionis
  | ResponsioQ17A6.res1 => (ObiectioQ17A6.obj1, ModusResponsionis.refutatioPraemissae)
  | ResponsioQ17A6.res2 => (ObiectioQ17A6.obj2, ModusResponsionis.refutatioPraemissae)

/-- Direct-response indicator for `I-II.q17.a6`: `OBJ_3` is answered directly in the *respondeo*. -/
def directRespQ17A6 : ObiectioQ17A6 → Bool
  | ObiectioQ17A6.obj3 => true
  | _ => false

/-- Objections of `I-II.q17.a8` (3 objections, 3 *ad* replies, many-to-many relation). -/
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

/-- Exact many-to-many Disputatio map for `I-II.q17.a8`:
`[RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_1,OBJ_2,OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]`. -/
def mappaDisputatioQ17A8 : ResponsioQ17A8 → ObiectioQ17A8 → Option ModusResponsionis
  | ResponsioQ17A8.res1, ObiectioQ17A8.obj1 => some ModusResponsionis.refutatioPraemissae
  | ResponsioQ17A8.res2, ObiectioQ17A8.obj1 => some ModusResponsionis.distinctioSecundumQuid
  | ResponsioQ17A8.res2, ObiectioQ17A8.obj2 => some ModusResponsionis.distinctioSecundumQuid
  | ResponsioQ17A8.res2, ObiectioQ17A8.obj3 => some ModusResponsionis.distinctioSecundumQuid
  | ResponsioQ17A8.res3, ObiectioQ17A8.obj3 => some ModusResponsionis.refutatioPraemissae
  | _, _ => none

/-- Domain interface and structural Thomistic constraints for `ST I-II, qq. 16-18`. -/
structure SpecI_II_Q16_Q18_DeActibusHumanis (U : Type) where
  ontologia                         : OntologiaPrima U
  ordoModalis                       : OrdoModalis
  distinctioActuum                  : DistinctioReEtRatione U
  regestum                          : RegestumLogicum
  ratioTerminus                     : U → FormalSumma.Kernel.Ratio
  esseActus                         : U → FormalSumma.Kernel.Esse U
  naturaSubiecti                    : U → FormalSumma.Kernel.Natura U
  genusActus                        : U → GenusActus
  facultasActus                     : U → FacultasActus
  modusAppetitus                    : U → ModusAppetitus
  modusPrincipatus                  : U → ModusPrincipatus
  agens                             : U → U
  habitusSubiecti                   : U → Prop
  virtusSubiecti                    : U → Prop
  motusActus                        : U → Prop
  estUsus                           : U → Prop
  applicatioAdOperationem           : U → U → Prop
  praesupponitActumRationis         : U → Prop
  praesupponitActumVoluntatis       : U → Prop
  movetAliasPotentias               : U → Prop
  ususAgentisPred                   : QualifiedPred U RespectusUsus
  ususObiectiPred                   : QualifiedPred U RespectusUsus
  cognoscitProportionemAdFinem      : U → Prop
  habetRationem                     : U → Prop
  habetVoluntatem                   : U → Prop
  estUltimusFinis                   : U → Prop
  estAdFinem                        : U → Prop
  estFinisIntermedius               : U → Prop
  obiectumUsus                      : U → U → Prop
  estElectio                        : U → Prop
  praeceditInOrdineExecutionis      : U → U → Prop
  praeceditInOrdineRationisRef      : U → U → Prop
  estImperium                       : U → Prop
  imperiumPred                      : QualifiedPred U RespectusImperii
  imperiumMovetPerOrdinationem      : U → U → Prop
  potestImperare                    : U → Prop
  impetusNaturalis                  : U → Prop
  actusImperatus                    : U → U → Prop
  unumInGenereMoris                 : U → U → Prop
  estActusVoluntatis                : U → Prop
  estPrimusActusVoluntatisNat       : U → Prop
  imperariPred                      : QualifiedPred U RespectusImperii
  ratioReflectiturSupraSe           : U → Prop
  estApprehensioEvidens             : U → Prop
  estAssensusVoluntarius            : U → Prop
  estActusAppetitusSensitivi        : U → Prop
  dependetARationeParticulari       : U → Prop
  motusPraeveniensResistit          : U → Prop
  estActusAnimaeVegetabilis         : U → Prop
  estActusMembriExterioris          : U → Prop
  organumPotentiaeMotivae           : U → Prop
  motusVoluntariusMembri            : U → Prop
  impedimentumOrgani                : U → Prop
  substantiaActusAnalogue           : U → Prop
  accidensCircumstantiaAnalogue     : U → Prop
  habetEsseActuale                  : U → Prop
  habetPlenitudinemEssendi          : U → Prop
  defectusDebitaePerfectionis       : U → Prop
  bonitasPred                       : QualifiedPred U RespectusBonitatis
  malitiaPred                       : QualifiedPred U RespectusBonitatis
  obiectum                          : U → U
  finisActus                        : U → U
  estCircumstantia                  : U → Prop
  circumstantia                     : U → U → Prop
  conditioObiecti                   : U → ConditioObiecti
  circumstantiaDebita               : U → Prop
  finisDebitus                      : U → Prop
  speciesMoralis                    : U → U
  speciesExObiecto                  : U → U
  speciesExFine                     : U → U
  speciesPhysica                    : U → U
  qualitasInSpecie                  : U → QualitasMoralis
  qualitasInIndividuo               : U → QualitasMoralis
  actusInteriorVoluntatis           : U → U
  actusExterior                     : U → U
  relatioObiectiAdFinem             : U → CausalitasModus
  contineturSubGenere               : U → U → Prop
  mutatOrdinemRationisSpecialem     : U → U → Prop
  augetBonitatemVelMalitiam         : U → U → Prop
  constituitSpeciemMoralem          : U → U → Prop
  disputatioQ17A6_obj               : ObiectioQ17A6 → Prop
  disputatioQ17A6_sc                : Prop
  disputatioQ17A6_res               : ResponsioQ17A6 → Prop
  disputatioQ17A6_directResp        : ObiectioQ17A6 → Prop
  disputatioQ17A8_obj               : ObiectioQ17A8 → Prop
  disputatioQ17A8_sc                : Prop
  disputatioQ17A8_res               : ResponsioQ17A8 → Prop
  -- Q16.a1: De usu ut actu voluntatis
  q16_a1_usus_est_actus_voluntatis :
    ∀ u, estUsus u →
      facultasActus u = FacultasActus.voluntas ∧
      estActusVoluntatis u ∧
      (∃ op, applicatioAdOperationem u op) ∧
      praesupponitActumRationis u ∧
      movetAliasPotentias u
  -- Q16.a2: De usu in brutis animalibus
  q16_a2_usus_bruta :
    ∀ x, ontologia.gradus x = GradusEntis.substantiaCorporeaBruta →
      ¬ cognoscitProportionemAdFinem x ∧
      ¬ ususAgentisPred.simpliciter x ∧
      ususAgentisPred.secundumQuid RespectusUsus.secundumInstinctumNaturalem x
  q16_a2_usus_rationalis :
    ∀ x, ontologia.gradus x = GradusEntis.substantiaCompositaRationalis →
      habetRationem x ∧ habetVoluntatem x ∧ cognoscitProportionemAdFinem x ∧
      ususAgentisPred.simpliciter x
  -- Q16.a3: Utrum usus sit etiam ultimi finis
  q16_a3_ultimus_finis_non_sub_usu :
    ∀ x, estUltimusFinis x → ¬ ususObiectiPred.simpliciter x
  q16_a3_ad_finem_sub_usu :
    ∀ x, estAdFinem x → ususObiectiPred.simpliciter x
  q16_a3_finis_intermedius_secundum_quid :
    ∀ x, estFinisIntermedius x →
      ususObiectiPred.secundumQuid RespectusUsus.secundumFinemIntermedium x
  -- Q16.a4: De ordine usus ad electionem
  q16_a4_electio_praecedit_usum_executionis :
    ∀ e u, estElectio e → estUsus u →
      praeceditInOrdineExecutionis e u ∧ ¬ praeceditInOrdineExecutionis u e
  -- Q17.a1: Utrum imperare sit actus rationis an voluntatis
  q17_a1_imperium_est_actus_rationis :
    ∀ i, estImperium i →
      facultasActus i = FacultasActus.ratio ∧
      imperiumPred.simpliciter i ∧
      praesupponitActumVoluntatis i ∧
      imperiumPred.secundumQuid RespectusImperii.secundumVirtutemMoventemVoluntatis i
  -- Q17.a2: Utrum imperare pertineat ad bruta animalia
  q17_a2_bruta_non_imperant :
    ∀ x, ontologia.gradus x = GradusEntis.substantiaCorporeaBruta →
      ¬ habetRationem x ∧ ¬ potestImperare x ∧ impetusNaturalis x
  q17_a2_rationales_imperant :
    ∀ x, potestImperare x → habetRationem x ∧ habetVoluntatem x
  -- Q17.a3: De ordine imperii ad usum
  q17_a3_ordo_usus_et_imperii :
    ∀ uRef i uExec,
      estUsus uRef → estImperium i → estUsus uExec →
      imperiumPred.secundumQuid RespectusImperii.secundumUsusInRationeReferente i →
      imperiumPred.secundumQuid RespectusImperii.secundumUsusInPotentiaExecutiva i →
      praeceditInOrdineRationisRef uRef i ∧ praeceditInOrdineExecutionis i uExec
  -- Q17.a4: Utrum imperium et actus imperatus sint unus actus vel diversi
  q17_a4_unum_et_diversum :
    ∀ i a, estImperium i → actusImperatus i a →
      unumInGenereMoris i a ∧
      imperiumPred.secundumQuid RespectusImperii.secundumTotumMorale i ∧
      distinctioActuum.differensRatione i a ∧
      ¬ distinctioActuum.idemRe i a
  -- Q17.a5: Utrum actus voluntatis imperetur
  q17_a5_voluntas_imperatur :
    ∀ w, estActusVoluntatis w → ¬ estPrimusActusVoluntatisNat w →
      imperariPred.simpliciter w
  q17_a5_primus_actus_non_imperatur :
    ∃ w0, estActusVoluntatis w0 ∧ estPrimusActusVoluntatisNat w0 ∧
      ¬ imperariPred.simpliciter w0
  -- Q17.a6: Utrum actus rationis imperetur (NON-BIJ Disputatio)
  q17_a6_ratio_reflectitur :
    ∀ a, facultasActus a = FacultasActus.ratio →
      ratioReflectiturSupraSe (agens a) ∧
      imperariPred.secundumQuid RespectusImperii.secundumExercitiumActus a
  q17_a6_evidens_vs_voluntarius :
    ∀ a, facultasActus a = FacultasActus.ratio →
      (estApprehensioEvidens a →
        ¬ imperariPred.secundumQuid RespectusImperii.secundumAssensumEvidentem a) ∧
      (estAssensusVoluntarius a →
        imperariPred.secundumQuid RespectusImperii.secundumAssensumNonEvidentem a)
  q17_a6_disputatio_sc_et_directResp :
    disputatioQ17A6_sc ∧
    (∀ r : ResponsioQ17A6, disputatioQ17A6_res r →
      disputatioQ17A6_obj (mappaDisputatioQ17A6 r).1) ∧
    (∀ o : ObiectioQ17A6, directRespQ17A6 o = true → disputatioQ17A6_directResp o) ∧
    disputatioQ17A6_res ResponsioQ17A6.res1 ∧
    disputatioQ17A6_res ResponsioQ17A6.res2 ∧
    disputatioQ17A6_directResp ObiectioQ17A6.obj3
  -- Q17.a7: Utrum actus appetitus sensitivi imperetur
  q17_a7_appetitus_sensitivus :
    ∀ a, estActusAppetitusSensitivi a →
      facultasActus a = FacultasActus.appetitusSensitivus ∧
      modusAppetitus a = ModusAppetitus.appetitusAnimalis ∧
      modusPrincipatus a = ModusPrincipatus.politicusEtRegalis ∧
      dependetARationeParticulari a ∧
      imperariPred.simpliciter a
  q17_a7_resistentia_secundum_quid :
    ∃ a, estActusAppetitusSensitivi a ∧ motusPraeveniensResistit a ∧
      imperariPred.simpliciter a
  -- Q17.a8: Utrum actus animae vegetabilis imperetur (NON-BIJ Disputatio)
  q17_a8_anima_vegetabilis :
    ∀ a, estActusAnimaeVegetabilis a →
      facultasActus a = FacultasActus.animaVegetabilis ∧
      modusAppetitus a = ModusAppetitus.appetitusNaturalis ∧
      ¬ imperariPred.simpliciter a ∧
      imperariPred.secundumQuid RespectusImperii.secundumDispositionemExteriorem a
  q17_a8_disputatio_multi_to_multi :
    disputatioQ17A8_sc ∧
    (∀ (r : ResponsioQ17A8) (o : ObiectioQ17A8),
      (mappaDisputatioQ17A8 r o).isSome → disputatioQ17A8_res r ∧ disputatioQ17A8_obj o) ∧
    disputatioQ17A8_res ResponsioQ17A8.res1 ∧
    disputatioQ17A8_res ResponsioQ17A8.res2 ∧
    disputatioQ17A8_res ResponsioQ17A8.res3
  -- Q17.a9: Utrum actus exteriorum membrorum imperetur
  q17_a9_membra_exteriora :
    ∀ a, estActusMembriExterioris a →
      organumPotentiaeMotivae a →
      (motusVoluntariusMembri a ∧ ¬ impedimentumOrgani a → imperariPred.simpliciter a) ∧
      (impedimentumOrgani a →
        ¬ imperariPred.secundumQuid RespectusImperii.secundumImpedimentumOrgani a)
  -- Q18.a1: Utrum omnis actio sit bona, vel aliqua sit mala
  q18_a1_bonitas_secundum_esse :
    ∀ a, habetEsseActuale a →
      bonitasPred.secundumQuid RespectusBonitatis.secundumEsseActuale a
  q18_a1_plenitudo_vs_defectus :
    ∀ a, genusActus a = GenusActus.actusHumanus →
      (habetPlenitudinemEssendi a → bonitasPred.simpliciter a) ∧
      (defectusDebitaePerfectionis a → malitiaPred.simpliciter a ∧ ¬ bonitasPred.simpliciter a)
  q18_a1_existit_actio_mala :
    ∃ a, genusActus a = GenusActus.actusHumanus ∧ defectusDebitaePerfectionis a
  -- Q18.a2: Bonitas vel malitia ex obiecto
  q18_a2_ex_obiecto :
    ∀ a, genusActus a = GenusActus.actusHumanus →
      (conditioObiecti a = ConditioObiecti.conveniensRationi →
        bonitasPred.secundumQuid RespectusBonitatis.secundumObiectum a) ∧
      (conditioObiecti a = ConditioObiecti.repugnansRationi →
        malitiaPred.secundumQuid RespectusBonitatis.secundumObiectum a ∧
        defectusDebitaePerfectionis a)
  -- Q18.a3: Bonitas vel malitia ex circumstantia
  q18_a3_ex_circumstantia :
    ∀ a c, genusActus a = GenusActus.actusHumanus → circumstantia c a →
      substantiaActusAnalogue a ∧ accidensCircumstantiaAnalogue c ∧
      (¬ circumstantiaDebita c →
        malitiaPred.secundumQuid RespectusBonitatis.secundumCircumstantiam a ∧
        defectusDebitaePerfectionis a) ∧
      (circumstantiaDebita c →
        bonitasPred.secundumQuid RespectusBonitatis.secundumCircumstantiam a)
  -- Q18.a4: Bonitas vel malitia ex fine
  q18_a4_ex_fine :
    ∀ a, genusActus a = GenusActus.actusHumanus →
      (finisDebitus (finisActus a) →
        bonitasPred.secundumQuid RespectusBonitatis.secundumFinem a) ∧
      (¬ finisDebitus (finisActus a) →
        malitiaPred.secundumQuid RespectusBonitatis.secundumFinem a ∧
        defectusDebitaePerfectionis a)
  q18_a4_bonum_ex_integra_causa :
    ∀ a, genusActus a = GenusActus.actusHumanus →
      conditioObiecti a ≠ ConditioObiecti.repugnansRationi →
      (∀ c, circumstantia c a → circumstantiaDebita c) →
      finisDebitus (finisActus a) →
      habetPlenitudinemEssendi a
  -- Q18.a5: Actio bona vel mala in sua specie
  q18_a5_species_ex_obiecto :
    ∀ a, genusActus a = GenusActus.actusHumanus →
      speciesMoralis a = speciesExObiecto a ∧
      (conditioObiecti a = ConditioObiecti.conveniensRationi →
        qualitasInSpecie a = QualitasMoralis.bonum) ∧
      (conditioObiecti a = ConditioObiecti.repugnansRationi →
        qualitasInSpecie a = QualitasMoralis.malum)
  q18_a5_existunt_bona_et_mala_in_specie :
    (∃ a, genusActus a = GenusActus.actusHumanus ∧ qualitasInSpecie a = QualitasMoralis.bonum) ∧
    (∃ b, genusActus b = GenusActus.actusHumanus ∧ qualitasInSpecie b = QualitasMoralis.malum)
  -- Q18.a6: Species boni vel mali ex fine
  q18_a6_species_ex_fine :
    ∀ a, genusActus a = GenusActus.actusHumanus →
      obiectum (actusInteriorVoluntatis a) = finisActus a ∧
      speciesExFine a = speciesExObiecto (actusInteriorVoluntatis a) ∧
      speciesMoralis (actusExterior a) = speciesExObiecto (actusExterior a)
  -- Q18.a7: Subordinatio specierum (perSe vs perAccidens)
  q18_a7_subordinatio_perSe_perAccidens :
    ∀ a, genusActus a = GenusActus.actusHumanus →
      (relatioObiectiAdFinem a = CausalitasModus.perSe →
        contineturSubGenere (speciesExObiecto a) (speciesExFine a)) ∧
      (relatioObiectiAdFinem a = CausalitasModus.perAccidens →
        ¬ contineturSubGenere (speciesExObiecto a) (speciesExFine a) ∧
        ¬ contineturSubGenere (speciesExFine a) (speciesExObiecto a))
  -- Q18.a8: Actus indifferens secundum suam speciem
  q18_a8_indifferens_in_specie :
    ∀ a, conditioObiecti a = ConditioObiecti.neuterAdRationem →
      qualitasInSpecie a = QualitasMoralis.indifferens
  q18_a8_existit_indifferens_in_specie :
    ∃ a, genusActus a = GenusActus.actusHumanus ∧
      conditioObiecti a = ConditioObiecti.neuterAdRationem
  -- Q18.a9: Actus humanus individuus non indifferens
  q18_a9_nullus_actus_humanus_indifferens_in_individuo :
    ∀ a, genusActus a = GenusActus.actusHumanus →
      (habetPlenitudinemEssendi a → qualitasInIndividuo a = QualitasMoralis.bonum) ∧
      (defectusDebitaePerfectionis a → qualitasInIndividuo a = QualitasMoralis.malum) ∧
      (habetPlenitudinemEssendi a ∨ defectusDebitaePerfectionis a)
  q18_a9_actus_hominis_potest_esse_indifferens :
    ∃ a, genusActus a = GenusActus.actusHominis ∧
      qualitasInIndividuo a = QualitasMoralis.indifferens
  -- Q18.a10: Circumstantia constituens speciem moralem
  q18_a10_circumstantia_constituit_speciem :
    ∀ a c, genusActus a = GenusActus.actusHumanus → circumstantia c a →
      (mutatOrdinemRationisSpecialem c a ↔ constituitSpeciemMoralem c a)
  q18_a10_existit_circumstantia_specificans :
    ∃ a c, genusActus a = GenusActus.actusHumanus ∧
      estCircumstantia c ∧ circumstantia c a ∧ mutatOrdinemRationisSpecialem c a
  -- Q18.a11: Non omnis circumstantia augens bonitatem/malitiam mutat speciem
  q18_a11_existit_augmentum_sine_nova_specie :
    ∃ a c, genusActus a = GenusActus.actusHumanus ∧
      estCircumstantia c ∧ circumstantia c a ∧
      augetBonitatemVelMalitiam c a ∧ ¬ mutatOrdinemRationisSpecialem c a

/--
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "Voluntas", "Ratio", "ActusHumanus", "Motus"]
@english_summary "Use (uti) applies a thing to an operation and is principally an act of the will moving the other powers, presupposing an act of reason."
-/
def thesis_I_II_q16_a1 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∀ u, S.estUsus u →
      S.facultasActus u = FacultasActus.voluntas ∧
      S.estActusVoluntatis u ∧
      (∃ op, S.applicatioAdOperationem u op) ∧
      S.praesupponitActumRationis u ∧
      S.movetAliasPotentias u

/--
@provenance st_id="I-II.q16.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "Ratio", "Substantia", "Simpliciter", "SecundumQuid", "Natura"]
@english_summary "Proper use belongs only to rational creatures apprehending the order of means to end; irrational animals lack use simpliciter and have only a likeness of use secundum quid by natural instinct."
-/
def thesis_I_II_q16_a2 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    (∀ x, S.ontologia.gradus x = GradusEntis.substantiaCorporeaBruta →
      ¬ S.cognoscitProportionemAdFinem x ∧
      ¬ S.ususAgentisPred.simpliciter x ∧
      S.ususAgentisPred.secundumQuid RespectusUsus.secundumInstinctumNaturalem x) ∧
    (∀ x, S.ontologia.gradus x = GradusEntis.substantiaCompositaRationalis →
      S.habetRationem x ∧ S.cognoscitProportionemAdFinem x ∧ S.ususAgentisPred.simpliciter x)

/--
@provenance st_id="I-II.q16.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "UltimusFinis", "Simpliciter", "SecundumQuid"]
@english_summary "Strict use concerns only what is ordered to the end (ea quae sunt ad finem), not the last end (ultimus finis) itself; an intermediate end admits use secundum quid insofar as it is ordered further."
-/
def thesis_I_II_q16_a3 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    (∀ x, S.estUltimusFinis x → ¬ S.ususObiectiPred.simpliciter x) ∧
    (∀ x, S.estAdFinem x → S.ususObiectiPred.simpliciter x) ∧
    (∀ x, S.estFinisIntermedius x →
      S.ususObiectiPred.secundumQuid RespectusUsus.secundumFinemIntermedium x)

/--
@provenance st_id="I-II.q16.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "Electio", "Voluntas", "ActusHumanus"]
@english_summary "Choice (electio) precedes executive use (usus) in the order of execution; use does not precede choice in that order."
-/
def thesis_I_II_q16_a4 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∀ e u, S.estElectio e → S.estUsus u →
      S.praeceditInOrdineExecutionis e u ∧ ¬ S.praeceditInOrdineExecutionis u e

/--
@provenance st_id="I-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Voluntas", "Simpliciter", "SecundumQuid", "Motus"]
@english_summary "Command (imperium) is essentially an act of reason simpliciter, presupposing a prior act of the will from which it derives its moving efficacy secundum quid."
-/
def thesis_I_II_q17_a1 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∀ i, S.estImperium i →
      S.facultasActus i = FacultasActus.ratio ∧
      S.imperiumPred.simpliciter i ∧
      S.praesupponitActumVoluntatis i ∧
      S.imperiumPred.secundumQuid RespectusImperii.secundumVirtutemMoventemVoluntatis i

/--
@provenance st_id="I-II.q17.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Substantia", "Natura"]
@english_summary "Because command intimates an ordered direction belonging to reason, irrational animals lack the power to command and act only by natural impulse."
-/
def thesis_I_II_q17_a2 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    (∀ x, S.ontologia.gradus x = GradusEntis.substantiaCorporeaBruta →
      ¬ S.habetRationem x ∧ ¬ S.potestImperare x ∧ S.impetusNaturalis x) ∧
    (∀ x, S.potestImperare x → S.habetRationem x ∧ S.habetVoluntatem x)

/--
@provenance st_id="I-II.q17.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Usus", "Ratio", "Electio", "SecundumQuid"]
@english_summary "Use as referring means to the end in reason precedes command, whereas command precedes the executive use performed by the commanded power."
-/
def thesis_I_II_q17_a3 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∀ uRef i uExec,
      S.estUsus uRef → S.estImperium i → S.estUsus uExec →
      S.imperiumPred.secundumQuid RespectusImperii.secundumUsusInRationeReferente i →
      S.imperiumPred.secundumQuid RespectusImperii.secundumUsusInPotentiaExecutiva i →
      S.praeceditInOrdineRationisRef uRef i ∧ S.praeceditInOrdineExecutionis i uExec

/--
@provenance st_id="I-II.q17.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Command and the commanded act are one in the whole moral genus (as form and matter of one human act), while remaining conceptually distinct acts belonging to diverse powers."
-/
def thesis_I_II_q17_a4 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∀ i a, S.estImperium i → S.actusImperatus i a →
      S.unumInGenereMoris i a ∧
      S.imperiumPred.secundumQuid RespectusImperii.secundumTotumMorale i ∧
      S.distinctioActuum.differensRatione i a ∧
      ¬ S.distinctioActuum.idemRe i a

/--
@provenance st_id="I-II.q17.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Voluntas", "Ratio", "Natura"]
@english_summary "An act of the will can be commanded by reason, avoiding infinite regress because the first natural act of the will is not itself commanded."
-/
def thesis_I_II_q17_a5 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    (∀ w, S.estActusVoluntatis w → ¬ S.estPrimusActusVoluntatisNat w →
      S.imperariPred.simpliciter w) ∧
    (∃ w0, S.estActusVoluntatis w0 ∧ S.estPrimusActusVoluntatisNat w0 ∧
      ¬ S.imperariPred.simpliciter w0)

/--
@provenance st_id="I-II.q17.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "SecundumQuid"]
@english_summary "Reason reflects upon itself and commands its own exercise, though assent to evidently known truth is not commanded while non-evident voluntary assent is. Disputatio is explicitly non-bijective: 3 OBJ, 1 SC, 2 RES (res1->obj1, res2->obj2 refuting premises), and obj3 answered directly in the respondeo."
-/
def thesis_I_II_q17_a6 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    (∀ a, S.facultasActus a = FacultasActus.ratio →
      S.ratioReflectiturSupraSe (S.agens a) ∧
      S.imperariPred.secundumQuid RespectusImperii.secundumExercitiumActus a ∧
      (S.estApprehensioEvidens a →
        ¬ S.imperariPred.secundumQuid RespectusImperii.secundumAssensumEvidentem a) ∧
      (S.estAssensusVoluntarius a →
        S.imperariPred.secundumQuid RespectusImperii.secundumAssensumNonEvidentem a)) ∧
    (∀ r : ResponsioQ17A6, (mappaDisputatioQ17A6 r).1 ≠ ObiectioQ17A6.obj3) ∧
    directRespQ17A6 ObiectioQ17A6.obj3 = true ∧
    S.disputatioQ17A6_sc ∧
    S.disputatioQ17A6_obj ObiectioQ17A6.obj1 ∧
    S.disputatioQ17A6_obj ObiectioQ17A6.obj2 ∧
    S.disputatioQ17A6_directResp ObiectioQ17A6.obj3

/--
@provenance st_id="I-II.q17.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Motus", "Virtus", "SecundumQuid"]
@english_summary "The act of the sensitive appetite is subject to command under a politic and royal (not despotic) rule through particular reason, admitting sudden resistance secundum quid from antecedent movement."
-/
def thesis_I_II_q17_a7 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    (∀ a, S.estActusAppetitusSensitivi a →
      S.modusAppetitus a = ModusAppetitus.appetitusAnimalis ∧
      S.modusPrincipatus a = ModusPrincipatus.politicusEtRegalis ∧
      S.modusPrincipatus a ≠ ModusPrincipatus.despoticus ∧
      S.dependetARationeParticulari a ∧
      S.imperariPred.simpliciter a) ∧
    (∃ a, S.estActusAppetitusSensitivi a ∧ S.motusPraeveniensResistit a)

/--
@provenance st_id="I-II.q17.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Acts of the vegetal soul proceed from natural appetite and are not subject to command simpliciter, though external dispositions affecting them can be governed secundum quid. Disputatio is explicitly many-to-many: res1->obj1 (refuted premise), res2->obj1,obj2,obj3 (distinguished secundum quid), res3->obj3 (refuted premise)."
-/
def thesis_I_II_q17_a8 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    (∀ a, S.estActusAnimaeVegetabilis a →
      S.modusAppetitus a = ModusAppetitus.appetitusNaturalis ∧
      ¬ S.imperariPred.simpliciter a ∧
      S.imperariPred.secundumQuid RespectusImperii.secundumDispositionemExteriorem a) ∧
    (mappaDisputatioQ17A8 ResponsioQ17A8.res1 ObiectioQ17A8.obj1 =
      some ModusResponsionis.refutatioPraemissae) ∧
    (mappaDisputatioQ17A8 ResponsioQ17A8.res2 ObiectioQ17A8.obj1 =
      some ModusResponsionis.distinctioSecundumQuid ∧
     mappaDisputatioQ17A8 ResponsioQ17A8.res2 ObiectioQ17A8.obj2 =
      some ModusResponsionis.distinctioSecundumQuid ∧
     mappaDisputatioQ17A8 ResponsioQ17A8.res2 ObiectioQ17A8.obj3 =
      some ModusResponsionis.distinctioSecundumQuid) ∧
    (mappaDisputatioQ17A8 ResponsioQ17A8.res3 ObiectioQ17A8.obj3 =
      some ModusResponsionis.refutatioPraemissae) ∧
    S.disputatioQ17A8_sc ∧
    S.disputatioQ17A8_obj ObiectioQ17A8.obj1 ∧
    S.disputatioQ17A8_obj ObiectioQ17A8.obj2 ∧
    S.disputatioQ17A8_obj ObiectioQ17A8.obj3

/--
@provenance st_id="I-II.q17.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Motus", "SecundumQuid"]
@english_summary "Acts of external bodily members are commanded insofar as they serve as unimpeded organs of the motive power under voluntary motion, with organic impediment exempting them secundum quid."
-/
def thesis_I_II_q17_a9 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∀ a, S.estActusMembriExterioris a → S.organumPotentiaeMotivae a →
      (S.motusVoluntariusMembri a ∧ ¬ S.impedimentumOrgani a → S.imperariPred.simpliciter a) ∧
      (S.impedimentumOrgani a →
        ¬ S.imperariPred.secundumQuid RespectusImperii.secundumImpedimentumOrgani a)

/--
@provenance st_id="I-II.q18.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ens", "Esse", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Every action has goodness secundum quid insofar as it has being (esse), yet not every human action is good simpliciter: any defect in due fullness of being renders a human action evil."
-/
def thesis_I_II_q18_a1 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    (∀ a, S.habetEsseActuale a →
      S.bonitasPred.secundumQuid RespectusBonitatis.secundumEsseActuale a) ∧
    (∃ a, S.genusActus a = GenusActus.actusHumanus ∧
      S.malitiaPred.simpliciter a ∧ ¬ S.bonitasPred.simpliciter a)

/--
@provenance st_id="I-II.q18.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Conveniens", "Ratio", "SecundumQuid"]
@english_summary "The primary goodness or malice of a human action derives from its object insofar as the object is fitting (conveniens) or repugnant to reason."
-/
def thesis_I_II_q18_a2 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∀ a, S.genusActus a = GenusActus.actusHumanus →
      (S.conditioObiecti a = ConditioObiecti.conveniensRationi →
        S.bonitasPred.secundumQuid RespectusBonitatis.secundumObiectum a) ∧
      (S.conditioObiecti a = ConditioObiecti.repugnansRationi →
        S.malitiaPred.secundumQuid RespectusBonitatis.secundumObiectum a ∧
        S.defectusDebitaePerfectionis a)

/--
@provenance st_id="I-II.q18.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Substantia", "Accidens", "ActusHumanus", "SecundumQuid"]
@english_summary "As accidents supervene upon substance for full perfection, circumstances add goodness or malice to a human action, and an unfitting circumstance induces a defect of due perfection."
-/
def thesis_I_II_q18_a3 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∀ a c, S.genusActus a = GenusActus.actusHumanus → S.circumstantia c a →
      S.substantiaActusAnalogue a ∧ S.accidensCircumstantiaAnalogue c ∧
      (¬ S.circumstantiaDebita c →
        S.malitiaPred.secundumQuid RespectusBonitatis.secundumCircumstantiam a ∧
        S.defectusDebitaePerfectionis a) ∧
      (S.circumstantiaDebita c →
        S.bonitasPred.secundumQuid RespectusBonitatis.secundumCircumstantiam a)

/--
@provenance st_id="I-II.q18.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Esse", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "A human action derives goodness or malice from its end (finis), and unqualified goodness (bonum simpliciter) requires integrity of object, circumstances, and end."
-/
def thesis_I_II_q18_a4 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∀ a, S.genusActus a = GenusActus.actusHumanus →
      (S.finisDebitus (S.finisActus a) →
        S.bonitasPred.secundumQuid RespectusBonitatis.secundumFinem a) ∧
      (¬ S.finisDebitus (S.finisActus a) →
        S.malitiaPred.secundumQuid RespectusBonitatis.secundumFinem a ∧
        S.defectusDebitaePerfectionis a) ∧
      (S.conditioObiecti a ≠ ConditioObiecti.repugnansRationi →
        (∀ c, S.circumstantia c a → S.circumstantiaDebita c) →
        S.finisDebitus (S.finisActus a) →
        S.bonitasPred.simpliciter a)

/--
@provenance st_id="I-II.q18.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "Conveniens"]
@english_summary "Human actions have the moral species of good or evil from their object's conformity or repugnance to reason, so both good-in-species and evil-in-species human actions exist."
-/
def thesis_I_II_q18_a5 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    (∀ a, S.genusActus a = GenusActus.actusHumanus →
      S.speciesMoralis a = S.speciesExObiecto a ∧
      (S.conditioObiecti a = ConditioObiecti.conveniensRationi →
        S.qualitasInSpecie a = QualitasMoralis.bonum) ∧
      (S.conditioObiecti a = ConditioObiecti.repugnansRationi →
        S.qualitasInSpecie a = QualitasMoralis.malum)) ∧
    (∃ a, S.genusActus a = GenusActus.actusHumanus ∧ S.qualitasInSpecie a = QualitasMoralis.bonum) ∧
    (∃ b, S.genusActus b = GenusActus.actusHumanus ∧ S.qualitasInSpecie b = QualitasMoralis.malum)

/--
@provenance st_id="I-II.q18.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Voluntas", "UltimusFinis"]
@english_summary "The end (finis) is the proper object of the interior act of the will and confers the formal species of good or evil, while the exterior act takes its species from its external object."
-/
def thesis_I_II_q18_a6 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∀ a, S.genusActus a = GenusActus.actusHumanus →
      S.obiectum (S.actusInteriorVoluntatis a) = S.finisActus a ∧
      S.speciesExFine a = S.speciesExObiecto (S.actusInteriorVoluntatis a) ∧
      S.speciesMoralis (S.actusExterior a) = S.speciesExObiecto (S.actusExterior a)

/--
@provenance st_id="I-II.q18.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "ActusHumanus"]
@english_summary "When the object is ordered per se to the end, its species is contained under the more formal species from the end as under a genus; when ordered per accidens, neither species is contained under the other."
-/
def thesis_I_II_q18_a7 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∀ a, S.genusActus a = GenusActus.actusHumanus →
      (S.relatioObiectiAdFinem a = CausalitasModus.perSe →
        S.contineturSubGenere (S.speciesExObiecto a) (S.speciesExFine a)) ∧
      (S.relatioObiectiAdFinem a = CausalitasModus.perAccidens →
        ¬ S.contineturSubGenere (S.speciesExObiecto a) (S.speciesExFine a) ∧
        ¬ S.contineturSubGenere (S.speciesExFine a) (S.speciesExObiecto a))

/--
@provenance st_id="I-II.q18.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio"]
@english_summary "There exist human actions indifferent in their species, namely those whose objects imply neither conformity nor repugnance to the order of reason."
-/
def thesis_I_II_q18_a8 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∃ a, S.genusActus a = GenusActus.actusHumanus ∧
      S.conditioObiecti a = ConditioObiecti.neuterAdRationem ∧
      S.qualitasInSpecie a = QualitasMoralis.indifferens

/--
@provenance st_id="I-II.q18.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Circumstantia", "UltimusFinis"]
@english_summary "No individual deliberate human act (actus humanus) is morally indifferent (each is either good or evil in individuo), though a non-deliberate actus hominis may be indifferent."
-/
def thesis_I_II_q18_a9 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    (∀ a, S.genusActus a = GenusActus.actusHumanus →
      S.qualitasInIndividuo a ≠ QualitasMoralis.indifferens) ∧
    (∃ b, S.genusActus b = GenusActus.actusHominis ∧
      S.qualitasInIndividuo b = QualitasMoralis.indifferens)

/--
@provenance st_id="I-II.q18.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Ratio", "ActusHumanus"]
@english_summary "A circumstance constitutes a moral action in a species of good or evil precisely when it bears a special relation of conformity or repugnance to reason."
-/
def thesis_I_II_q18_a10 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    (∀ a c, S.genusActus a = GenusActus.actusHumanus → S.circumstantia c a →
      (S.mutatOrdinemRationisSpecialem c a ↔ S.constituitSpeciemMoralem c a)) ∧
    (∃ a c, S.genusActus a = GenusActus.actusHumanus ∧
      S.estCircumstantia c ∧ S.circumstantia c a ∧ S.constituitSpeciemMoralem c a)

/--
@provenance st_id="I-II.q18.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Ratio", "Virtus", "Habitus", "ActusHumanus"]
@english_summary "Not every circumstance increasing moral goodness or malice constitutes a new moral species; some merely intensify goodness or malice within the same species without introducing a special new order to reason."
-/
def thesis_I_II_q18_a11 : Prop :=
  ∀ (U : Type) (S : SpecI_II_Q16_Q18_DeActibusHumanis U),
    ∃ a c, S.genusActus a = GenusActus.actusHumanus ∧
      S.estCircumstantia c ∧ S.circumstantia c a ∧
      S.augetBonitatemVelMalitiam c a ∧ ¬ S.constituitSpeciemMoralem c a

end FormalSumma.BlindA.I_II_Q16_Q18_DeActibusHumanis
