import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q23_Q26_DeIncarnatione

/-!
@provenance st_id="III.q23.a4" locus="obiectio" authorship=ADVERSARIAL_MUTANT register=S1_METAPHYSICS
@latin_terms ["Filiatio", "Hypostasis", "Persona", "Suppositum", "Natura", "Simpliciter", "SecundumQuid", "EssentiaDivina", "PersonaDivina", "Ratio"]
@english_summary "Counterfeit-satisfiable adversarial mutant suite for ST III, qq. 23-26 (III_Q23_Q26_DeIncarnatione), proving both refutation under RespondeoBody and counterfeit satisfiability (∃ M_counter, Mutant M_counter ∧ ¬ RespondeoBody M_counter) for 4 OBJ-* objection mutants and 4 MUT-* historical counter-positions."
-/

namespace FormalSumma.Mutants.III_Q23_Q26_DeIncarnationeMutants

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q23_Q26_DeIncarnatione
open FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione
open FormalSumma.Models

/-! ### Self-Contained Base Witness Over `Ω₀` (For Minimal Single-Field Mutations) -/

private def baseOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

private def baseSystemaTrinitarium : SystemaTrinitarium EntitasUniversi where
  essentiaUnica        := .deusActusPurus
  essentiaPersonae     := fun _ => .deusActusPurus
  idemReCumEssentia    := fun _ => rfl
  relatioConstitutiva  := fun
    | .pater          => .paternitas
    | .filius         => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := by
    intro p q hpq
    cases p <;> cases q <;> simp_all

private def baseDistinctioConceptualis : DistinctioReEtRatione Ratio where
  idemRe := fun a b =>
    (a = ⟨"persona"⟩ ∧ b = ⟨"hypostasis"⟩) ∨
    (a = ⟨"motus_in_imaginem"⟩ ∧ b = ⟨"motus_in_prototypum"⟩) ∨
    a = b
  differensRatione := fun a b => a ≠ b

private def baseChristusViator : RationalAgentState :=
  { personId       := 0
    statusViae     := .inVia
    characters     := ⟨false, false, none⟩
    graceAndHabits := ⟨true, true, true, true, true⟩
    ecclesialBonds := ⟨false, false, false⟩ }

private def baseNexus : List NexusDisputationis :=
  [ ⟨id_III_q23_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q23_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q23_a1, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q23_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q23_a2, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q23_a2, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q23_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q23_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q23_a3, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q23_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q23_a4, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q23_a4, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q24_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q24_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q24_a1, 3, some 3, .distinguishedSecundumQuid⟩
  , ⟨id_III_q24_a2, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q24_a2, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q24_a2, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q24_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q24_a3, 1, some 2, .refutedPremise⟩
  , ⟨id_III_q24_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q24_a3, 3, some 2, .refutedPremise⟩
  , ⟨id_III_q24_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q24_a4, 2, none,   .absorbedInRespondeo⟩
  , ⟨id_III_q24_a4, 3, some 2, .refutedPremise⟩
  , ⟨id_III_q25_a1, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q25_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q25_a1, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q25_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q25_a2, 2, none,   .absorbedInRespondeo⟩
  , ⟨id_III_q25_a2, 3, none,   .absorbedInRespondeo⟩
  , ⟨id_III_q25_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q25_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q25_a3, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q25_a3, 4, some 4, .distinguishedSecundumQuid⟩
  , ⟨id_III_q25_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q25_a4, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q25_a4, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q25_a5, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q25_a5, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q25_a5, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q25_a6, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q25_a6, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q25_a6, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q26_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q26_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q26_a1, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q26_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q26_a2, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q26_a2, 3, some 3, .refutedPremise⟩
  ]

private def baseValidResponsio (a : ArticulusId) (j : Nat) : Bool :=
  if a == id_III_q24_a3 then j == 1 || j == 2
  else if a == id_III_q24_a4 then j == 1 || j == 2
  else if a == id_III_q25_a2 then j == 1
  else true

private def baseState : III_Q23_Q26_DeIncarnationeState where
  ip                     := defaultIP
  U                      := EntitasUniversi
  Ess                    := EntitasUniversi
  ontologia              := omega0Ontologia
  ordoModalis            := baseOrdoModalis
  systemaTrinitarium     := baseSystemaTrinitarium
  distinctioConceptualis := baseDistinctioConceptualis
  deus                 := .deusActusPurus
  christusUtHomo       := .homo baseChristusViator
  beataVirgo           := .homo paulusViator
  imagoChristi         := .albedoInhaerens
  cruxChristi          := .panisSubstantia
  reliquiaSancti       := .speciesEucharisticaSineSubiecto
  creaturaRationalis   := .homo paulusViator
  homoCumCaritate      := .homo petrusViator
  creaturaIrrationalis := .panisSubstantia
  sacerdosVelPropheta  := .homo petrusViator
  esseDivinum         := ⟨.deusActusPurus⟩
  naturaHumanaChristi := ⟨.homo baseChristusViator⟩
  suppositumVerbi     := ⟨.deusActusPurus⟩
  ratioFiliationis    := ⟨"Filiatio"⟩
  predPaternitas :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .deusActusPurus ∧
        (r = .quoadPatremNaturalem ∨ r = .quoadPatremAdoptionis) }
  predPraedestSecQuid :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .homo baseChristusViator ∧
        (r = .quoadPropriamRationemActus ∨ r = .quoadSusceptibilitatemNaturae) }
  predExemplar :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .homo baseChristusViator ∧ r = .quoadTerminumEtEffectum }
  predCausa :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .homo baseChristusViator ∧ r = .quoadTerminumEtEffectum }
  predAdoratioChristi :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .homo baseChristusViator ∧
        (r = .quoadHypostasimAdoratam ∨ r = .quoadCausasHonoris) }
  predTraditioImaginum :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .albedoInhaerens ∧ r = .quoadTraditionemApostolicam }
  predCrucisUnio :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .panisSubstantia ∧ r = .quoadRepraesentationemEtContactum }
  predMediator :=
    { simpliciter  := fun x => x = .homo baseChristusViator
      secundumQuid := fun r x =>
        (x = .homo baseChristusViator ∧ r = .quoadPrincipalemEtPerfectivum) ∨
        (x = .homo petrusViator       ∧ r = .quoadDispositivumEtMinisteriale) }
  deoConvenitFiliosAdoptare                       := True
  deusInfinitaeBonitatis                          := True
  adoptioAdmittitAdHereditatemBeatitudinis        := True
  adoptioDivinaFacitIdoneumPerGratiam             := True
  adoptioDivinaSuppletIndigentiam                := False
  bonaSpiritualiaSimulInIntegroPossidentur        := True
  homoExtraneusQuoadGratiamEtGloriam              := True
  adoptareConvenitTotiTrinitati                   := True
  filiusNaturalisGenitusNonFactus                 := True
  filiusAdoptivusFactusPerGratiam                 := True
  unitateNaturaeUnaVirtusEtOperatioAdExtra        := True
  christusFiliusTotiusTrinitatis                  := False
  appropriatioPatriAuctoriFilioExemplariSpiritui  := True
  adoptariPropriumRationalisCreaturae             := True
  assimilatioVerbo := fun x m =>
    (x = .panisSubstantia    ∧ m = .secundumRationemFormae) ∨
    (x = .homo paulusViator  ∧ m = .secundumIntellectualitatem) ∨
    (x = .homo petrusViator  ∧ m = .secundumUnitatemGratiaeEtCaritatis)
  omnisRationalisCreaturaAdoptata                 := False
  omnisRationalisCreaturaCapaxAdoptionis          := True
  angeliPriusReceperuntAdoptionem                 := True
  creaturaIrrationalisAdoptatur                   := False
  filiatioConvenitHypostasiNonNaturae             := True
  inChristoUnicaPersonaIncreataVerbi              := True
  duoSuppositaInChristo                           := False
  diciturParticipativeQuodPerSeDicitur            := False
  christusFiliusAdoptivus                         := False
  christusFiliusNaturalisPerSe                    := True
  gratiaHabitualisChristiEffectusFiliationis      := True
  servitusRespicitNaturamNonFiliatio              := True
  christusPraedestinatus                          := True
  praedestinatioEstPraeordinatioAbAeternoInTempore := True
  unioHypostaticaCaditSubPraedestinatione         := True
  novitasInMenteDivina                            := False
  christusPraedestinatusRationeHumanaeNaturae     := True
  humanaNaturaEstFiliusDei                        := False
  praedestinatioSecundumApprehensionemSineFieri   := True
  christusSecundumQuodHomoPraedestinatus          := True
  humanaNaturaNonSemperUnitaVerbo                 := True
  christusFiliusDeiSecundumQuodHomo               := False
  quilibetHomoPraedestinatusEsseFiliusDei         := False
  magisProprieChristusHomoPraedestinatusFiliusDei := True
  exemplarQuoadBonumFiliationis                   := True
  exemplarQuoadModumGratiae                       := True
  exemplatumNonConformeturQuantumAdOmnia          := True
  subPraedestinationeCaditEtiamModusEtOrdo        := True
  deusDecrevitSalutemPerChristum                  := True
  honorDebeturTotiReiSubsistenti                  := True
  inChristoUnicaPersonaEtHypostasisEtSuppositum   := True
  trinitasTresAdoratiUnaCausa                     := True
  operatioEstRatioNonObiectumHonoris              := True
  adoratioHumanitatisUtResAdorataEstLatria        := True
  adoratioHumanitatisRationePerfectionisEstDulia  := True
  eademPersonaChristiLatriaEtDulia                := True
  caroChristiSeparataAVerboAdoraturLatria         := False
  caroChristiSeparataHyperdulia                   := True
  latriaHumanitatiNonRationeSuiSedDivinitatis     := True
  reverentiaImaginiUtResQuaedam                   := False
  adoratioLatriaeImaginiChristiInquantumImago     := True
  reverentiaAdCreaturamInsensibilemSecundumSe     := False
  imagoInCreaturaRationaliPericulumSistendi       := True
  cruxIpsaVenerandaRepraesentationeEtContactu     := True
  cruxIpsaAdorandaLatria                          := True
  effigiesCrucisAdorandaLatriaUtImago             := True
  cruxInEffectuSalutisVirtusDei                   := True
  aliaInstrumentaContactuNonImagineCrucis         := True
  latriaSoliDeoDebetur                            := True
  creaturaRationalisCapaxVenerationisSecundumSe   := True
  beataVirgoPuraCreaturaRationalis                := True
  cultusBeataeVirginis                            := fun m => m = .hyperdulia
  honorMatrisUtImagoInPrototypum                  := False
  reliquiaeSanctorumVenerandaeCongruoHonore       := True
  cultusReliquiarum                               := fun m => m = .dulia
  corporaSanctorumTemplaEtOrganaSpiritusSancti    := True
  corporaSanctorumResurrecturaConfigurandaChristo := True
  reliquiaeHonoranturPropterAnimamEtDeum          := True
  corpusMortuumIdemNumeroSimpliciterCumVivo       := False
  corpusMortuumIdemIdentitateMateriae             := True
  officiumMediatorisConiungereExtremaInMedio      := True
  christusReconciliavitPerMortemEtRedemptionem    := True
  angeliBoniPrincipaliterMediatores               := False
  daemonesBoniMediatores                          := False
  spiritusSanctusMediator                         := False
  ratioMediiDistareAbUtroqueExtremo               := True
  christusSecundumQuodDeusNonDiffertAPatreEtSpiritu := True
  christusMediatorSecundumQuodDeus                := False
  christusMediatorSecundumQuodHomo                := True
  christusHomoDistatADeoEtAbHominibusDignitate    := True
  christusHomoConiungitPraeceptisEtSatisfactione  := True
  plenitudoGratiaeExDivinitateUnita               := True
  auctoritativeDeusSatisfacereUtHomo              := True
  obiectioHold  := fun _ _ => False
  sedContraHold := fun _ _ => True
  respondeoHold := fun _ => True
  responsioHold := fun a j => baseValidResponsio a j = true
  nexusResolvit := fun n => n ∈ baseNexus

/-! ### Objection Mutants (`OBJ-*`) -/

/-- `OBJ_ChristusFiliusAdoptivus` (`III.q23.a4`):
Asserts that Christ as man is an adopted Son of God, positing two supposita in Christ. -/
def OBJ_ChristusFiliusAdoptivus (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.christusFiliusAdoptivus ∧ M.duoSuppositaInChristo

theorem OBJ_ChristusFiliusAdoptivus_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M →
         ¬ OBJ_ChristusFiliusAdoptivus M := by
  intro M hB hM
  exact (thm_III_q23_a4 M hB).2.2.2.2.2.2.1 hM.1

theorem OBJ_ChristusFiliusAdoptivus_counterfeit_sat :
    ∃ M_counter, OBJ_ChristusFiliusAdoptivus M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q23_Q26_DeIncarnationeState :=
    { baseState with
      christusFiliusAdoptivus := True
      duoSuppositaInChristo   := True }
  have hMut : OBJ_ChristusFiliusAdoptivus M_c := ⟨trivial, trivial⟩
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact OBJ_ChristusFiliusAdoptivus_refuted M_c hB hMut

/-- `OBJ_PraedestinatioSimpliciterUtHomo` (`III.q24.a2`):
Asserts that Christ *secundum quod homo* is Son of God and predestinated *simpliciter*. -/
def OBJ_PraedestinatioSimpliciterUtHomo (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.christusFiliusDeiSecundumQuodHomo ∧ M.predPraedestSecQuid.simpliciter M.christusUtHomo

theorem OBJ_PraedestinatioSimpliciterUtHomo_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M →
         ¬ OBJ_PraedestinatioSimpliciterUtHomo M := by
  intro M hB hM
  exact (thm_III_q24_a2 M hB).2.2.2.1 hM.1

theorem OBJ_PraedestinatioSimpliciterUtHomo_counterfeit_sat :
    ∃ M_counter, OBJ_PraedestinatioSimpliciterUtHomo M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q23_Q26_DeIncarnationeState :=
    { baseState with
      christusFiliusDeiSecundumQuodHomo := True
      predPraedestSecQuid :=
        { baseState.predPraedestSecQuid with simpliciter := fun _ => True } }
  have hMut : OBJ_PraedestinatioSimpliciterUtHomo M_c := ⟨trivial, trivial⟩
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact OBJ_PraedestinatioSimpliciterUtHomo_refuted M_c hB hMut

/-- `OBJ_CultusBeataeVirginisLatria` (`III.q25.a5`):
Asserts that the adoration of *latria* is due to the Blessed Virgin Mary. -/
def OBJ_CultusBeataeVirginisLatria (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.cultusBeataeVirginis ModusAdorationis.latria

theorem OBJ_CultusBeataeVirginisLatria_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M →
         ¬ OBJ_CultusBeataeVirginisLatria M := by
  intro M hB hM
  exact (thm_III_q25_a5 M hB).2.2.2.2.1 hM

theorem OBJ_CultusBeataeVirginisLatria_counterfeit_sat :
    ∃ M_counter, OBJ_CultusBeataeVirginisLatria M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q23_Q26_DeIncarnationeState :=
    { baseState with cultusBeataeVirginis := fun m => m = .latria ∨ m = .hyperdulia }
  have hMut : OBJ_CultusBeataeVirginisLatria M_c := Or.inl rfl
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact OBJ_CultusBeataeVirginisLatria_refuted M_c hB hMut

/-- `OBJ_ChristusMediatorSecundumQuodDeus` (`III.q26.a2`):
Asserts that Christ is the Mediator of God and men according to His divine nature. -/
def OBJ_ChristusMediatorSecundumQuodDeus (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.christusMediatorSecundumQuodDeus

theorem OBJ_ChristusMediatorSecundumQuodDeus_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M →
         ¬ OBJ_ChristusMediatorSecundumQuodDeus M := by
  intro M hB hM
  exact (thm_III_q26_a2 M hB).2.2.2.2.1 hM

theorem OBJ_ChristusMediatorSecundumQuodDeus_counterfeit_sat :
    ∃ M_counter, OBJ_ChristusMediatorSecundumQuodDeus M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q23_Q26_DeIncarnationeState :=
    { baseState with christusMediatorSecundumQuodDeus := True }
  refine ⟨M_c, trivial, ?_⟩
  intro hB
  exact OBJ_ChristusMediatorSecundumQuodDeus_refuted M_c hB trivial

/-! ### Historical Counter-Position Mutants (`MUT-*`) -/

/-- `MUT_AdoptionismusHispanicus` (`III.q23.a4`):
8th-century Spanish Adoptionism (Elipandus / Felix of Urgel) asserting that Christ as man is an
adopted Son by grace while what belongs *per se* to the Person can also be predicated
participatively. -/
def MUT_AdoptionismusHispanicus (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.christusFiliusAdoptivus ∧ M.diciturParticipativeQuodPerSeDicitur

theorem MUT_AdoptionismusHispanicus_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M →
         ¬ MUT_AdoptionismusHispanicus M := by
  intro M hB hM
  exact (thm_III_q23_a4 M hB).2.2.2.2.2.2.1 hM.1

theorem MUT_AdoptionismusHispanicus_counterfeit_sat :
    ∃ M_counter, MUT_AdoptionismusHispanicus M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q23_Q26_DeIncarnationeState :=
    { baseState with
      christusFiliusAdoptivus               := True
      diciturParticipativeQuodPerSeDicitur := True }
  have hMut : MUT_AdoptionismusHispanicus M_c := ⟨trivial, trivial⟩
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact MUT_AdoptionismusHispanicus_refuted M_c hB hMut

/-- `MUT_TritheisticAdoptiveAgency` (`III.q23.a2`):
Denies that adoption belongs *ad extra* to the whole Trinity and asserts that Christ is the
Son of the whole Trinity rather than of the Father alone. -/
def MUT_TritheisticAdoptiveAgency (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  ¬ M.adoptareConvenitTotiTrinitati ∧ M.christusFiliusTotiusTrinitatis

theorem MUT_TritheisticAdoptiveAgency_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M →
         ¬ MUT_TritheisticAdoptiveAgency M := by
  intro M hB hM
  exact hM.1 (thm_III_q23_a2 M hB).2.1

theorem MUT_TritheisticAdoptiveAgency_counterfeit_sat :
    ∃ M_counter, MUT_TritheisticAdoptiveAgency M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q23_Q26_DeIncarnationeState :=
    { baseState with
      adoptareConvenitTotiTrinitati := False
      christusFiliusTotiusTrinitatis := True }
  have hMut : MUT_TritheisticAdoptiveAgency M_c := ⟨id, trivial⟩
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact MUT_TritheisticAdoptiveAgency_refuted M_c hB hMut

/-- `MUT_Iconoclasmus` (`III.q25.a3`, `III.q25.a4`):
Iconoclastic denial of *latria* both to the image of Christ *inquantum imago* and to the true
Cross of Christ. -/
def MUT_Iconoclasmus (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  ¬ M.adoratioLatriaeImaginiChristiInquantumImago ∧ ¬ M.cruxIpsaAdorandaLatria

theorem MUT_Iconoclasmus_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M →
         ¬ MUT_Iconoclasmus M := by
  intro M hB hM
  exact hM.1 (thm_III_q25_a3 M hB).2.2.2.1

theorem MUT_Iconoclasmus_counterfeit_sat :
    ∃ M_counter, MUT_Iconoclasmus M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q23_Q26_DeIncarnationeState :=
    { baseState with
      adoratioLatriaeImaginiChristiInquantumImago := False
      cruxIpsaAdorandaLatria                      := False }
  have hMut : MUT_Iconoclasmus M_c := ⟨id, id⟩
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact MUT_Iconoclasmus_refuted M_c hB hMut

/-- `MUT_ArianSubordinationMediator` (`III.q26.a2`):
Arian / subordinationist position claiming Christ mediates *secundum quod Deus* by denying
His equality of nature with the Father and the Holy Spirit. -/
def MUT_ArianSubordinationMediator (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.christusMediatorSecundumQuodDeus ∧ ¬ M.christusSecundumQuodDeusNonDiffertAPatreEtSpiritu

theorem MUT_ArianSubordinationMediator_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M →
         ¬ MUT_ArianSubordinationMediator M := by
  intro M hB hM
  exact (thm_III_q26_a2 M hB).2.2.2.2.1 hM.1

theorem MUT_ArianSubordinationMediator_counterfeit_sat :
    ∃ M_counter, MUT_ArianSubordinationMediator M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q23_Q26_DeIncarnationeState :=
    { baseState with
      christusMediatorSecundumQuodDeus                  := True
      christusSecundumQuodDeusNonDiffertAPatreEtSpiritu := False }
  have hMut : MUT_ArianSubordinationMediator M_c := ⟨trivial, id⟩
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact MUT_ArianSubordinationMediator_refuted M_c hB hMut

end FormalSumma.Mutants.III_Q23_Q26_DeIncarnationeMutants
