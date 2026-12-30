import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q23_Q26_DeIncarnatione

/-!
@provenance st_id="III.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Virtus", "Filiatio", "Hypostasis", "Persona", "PerSe", "Suppositum", "Simpliciter", "SecundumSe", "Ratio", "Motus", "SecundumQuid", "EssentiaDivina", "PersonaDivina", "Conveniens", "Possibile", "IdemRe", "DifferensRatione"]
@english_summary "Concrete, non-trivial model witness for ST III, qq. 23-26 (III_Q23_Q26_DeIncarnatione) instantiated directly over the canonical Thomistic universe Ω₀, proving RespondeoBody witnessState, exact Ω₀ unification theorems by rfl, and |D| > 1 distinctness."
-/

namespace FormalSumma.Models.III_Q23_Q26_DeIncarnationeModel

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q23_Q26_DeIncarnatione
open FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione
open FormalSumma.Models

/-! ### Canonical Universe Anchor & Non-Collapsing Kernel Witnesses -/

/-- Direct link to the shared canonical Thomistic universe `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Non-collapsing Thomistic modality separating `conveniens` from `necessariumAbsolute`
(`ST III, q. 1, a. 2`), preventing trivial modal collapse in the model witness. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

/-- Concrete Trinitarian system over `EntitasUniversi` with numerical unity of divine essence
at `.deusActusPurus` and opposition of constitutive relations across the three Persons. -/
def witnessSystemaTrinitarium : SystemaTrinitarium EntitasUniversi where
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

/-- Concrete real-identity vs. conceptual-distinction operator over `Ratio`. -/
def witnessDistinctioConceptualis : DistinctioReEtRatione Ratio where
  idemRe := fun a b =>
    (a = ⟨"persona"⟩ ∧ b = ⟨"hypostasis"⟩) ∨
    (a = ⟨"motus_in_imaginem"⟩ ∧ b = ⟨"motus_in_prototypum"⟩) ∨
    a = b
  differensRatione := fun a b => a ≠ b

/-- Designated human state representing Christ's assumed human nature in `EntitasUniversi`
(distinct from `petrusViator` (`personId = 1`) and `paulusViator` (`personId = 2`)). -/
def christusViator : RationalAgentState :=
  { personId       := 0
    statusViae     := .inVia
    characters     := ⟨false, false, none⟩
    graceAndHabits := ⟨true, true, true, true, true⟩
    ecclesialBonds := ⟨false, false, false⟩ }

/-! ### Exact 50-Edge *Disputatio* Graph (`III.q23.a1–III.q26.a2`) -/

/-- Complete list of directed resolution edges matching `censusCluster` (16 articles,
including the 3 non-bijective articles `III.q24.a3`, `III.q24.a4`, `III.q25.a2`). -/
def canonicalNexus : List NexusDisputationis :=
  [ -- III.q23.a1 (3 OBJ, 3 RES)
    ⟨id_III_q23_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q23_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q23_a1, 3, some 3, .refutedPremise⟩
    -- III.q23.a2 (3 OBJ, 3 RES; OBJ_2 distinguished)
  , ⟨id_III_q23_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q23_a2, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q23_a2, 3, some 3, .refutedPremise⟩
    -- III.q23.a3 (3 OBJ, 3 RES)
  , ⟨id_III_q23_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q23_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q23_a3, 3, some 3, .refutedPremise⟩
    -- III.q23.a4 (3 OBJ, 3 RES)
  , ⟨id_III_q23_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q23_a4, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q23_a4, 3, some 3, .refutedPremise⟩
    -- III.q24.a1 (3 OBJ, 3 RES; OBJ_3 distinguished)
  , ⟨id_III_q24_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q24_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q24_a1, 3, some 3, .distinguishedSecundumQuid⟩
    -- III.q24.a2 (3 OBJ, 3 RES; OBJ_1, OBJ_2 distinguished)
  , ⟨id_III_q24_a2, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q24_a2, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q24_a2, 3, some 3, .refutedPremise⟩
    -- III.q24.a3 (NON-BIJ: 3 OBJ, 2 RES; RES_1->OBJ_1, RES_2->OBJ_1,2,3)
  , ⟨id_III_q24_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q24_a3, 1, some 2, .refutedPremise⟩
  , ⟨id_III_q24_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q24_a3, 3, some 2, .refutedPremise⟩
    -- III.q24.a4 (NON-BIJ: 3 OBJ, 2 RES; OBJ_2 absorbed, OBJ_3->RES_2)
  , ⟨id_III_q24_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q24_a4, 2, none,   .absorbedInRespondeo⟩
  , ⟨id_III_q24_a4, 3, some 2, .refutedPremise⟩
    -- III.q25.a1 (3 OBJ, 3 RES; OBJ_1 distinguished)
  , ⟨id_III_q25_a1, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q25_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q25_a1, 3, some 3, .refutedPremise⟩
    -- III.q25.a2 (NON-BIJ: 3 OBJ, 1 RES; OBJ_2, OBJ_3 absorbed)
  , ⟨id_III_q25_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q25_a2, 2, none,   .absorbedInRespondeo⟩
  , ⟨id_III_q25_a2, 3, none,   .absorbedInRespondeo⟩
    -- III.q25.a3 (4 OBJ, 4 RES; OBJ_4 distinguished)
  , ⟨id_III_q25_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q25_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q25_a3, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q25_a3, 4, some 4, .distinguishedSecundumQuid⟩
    -- III.q25.a4 (3 OBJ, 3 RES; OBJ_2 distinguished)
  , ⟨id_III_q25_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q25_a4, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q25_a4, 3, some 3, .refutedPremise⟩
    -- III.q25.a5 (3 OBJ, 3 RES)
  , ⟨id_III_q25_a5, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q25_a5, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q25_a5, 3, some 3, .refutedPremise⟩
    -- III.q25.a6 (3 OBJ, 3 RES)
  , ⟨id_III_q25_a6, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q25_a6, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q25_a6, 3, some 3, .refutedPremise⟩
    -- III.q26.a1 (3 OBJ, 3 RES)
  , ⟨id_III_q26_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q26_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q26_a1, 3, some 3, .refutedPremise⟩
    -- III.q26.a2 (3 OBJ, 3 RES)
  , ⟨id_III_q26_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q26_a2, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q26_a2, 3, some 3, .refutedPremise⟩
  ]

theorem canonicalNexus_length : canonicalNexus.length = 50 := by decide

/-- Decidable reply-index validity matching the exact `numResponsiones` of each article. -/
def validResponsio (a : ArticulusId) (j : Nat) : Bool :=
  if a == id_III_q24_a3 then j == 1 || j == 2
  else if a == id_III_q24_a4 then j == 1 || j == 2
  else if a == id_III_q25_a2 then j == 1
  else true

private def edgeResponsioValid (n : NexusDisputationis) : Bool :=
  match n.resIndex with
  | none   => true
  | some j => validResponsio n.articulus j

private def noSomeEdge (a : ArticulusId) (i : Nat) (n : NexusDisputationis) : Bool :=
  !(n.articulus == a && n.objIndex == i && n.resIndex.isSome)

private theorem canonicalNexus_all_valid :
    canonicalNexus.all edgeResponsioValid = true := by decide

private theorem canonicalNexus_q24_a4_obj2_no_some :
    canonicalNexus.all (noSomeEdge id_III_q24_a4 2) = true := by decide

private theorem canonicalNexus_q25_a2_obj2_no_some :
    canonicalNexus.all (noSomeEdge id_III_q25_a2 2) = true := by decide

private theorem canonicalNexus_q25_a2_obj3_no_some :
    canonicalNexus.all (noSomeEdge id_III_q25_a2 3) = true := by decide

/-! ### Canonical Witness State Over `Ω₀` (`witnessState`) -/

/-- Canonical instantiation of `III_Q23_Q26_DeIncarnationeState` directly over `EntitasUniversi`
and `omega0Ontologia` from `CanonicalUniverse`, grounded in `Ω₀`, `petrusViator`, and
`paulusViator`. -/
def witnessState :
    FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.III_Q23_Q26_DeIncarnationeState where
  ip                     := defaultIP
  U                      := EntitasUniversi
  Ess                    := EntitasUniversi
  ontologia              := omega0Ontologia
  ordoModalis            := witnessOrdoModalis
  systemaTrinitarium     := witnessSystemaTrinitarium
  distinctioConceptualis := witnessDistinctioConceptualis
  -- Designated subjects in `U`
  deus                 := .deusActusPurus
  christusUtHomo       := .homo christusViator
  beataVirgo           := .homo paulusViator
  imagoChristi         := .albedoInhaerens
  cruxChristi          := .panisSubstantia
  reliquiaSancti       := .speciesEucharisticaSineSubiecto
  creaturaRationalis   := .homo paulusViator
  homoCumCaritate      := .homo petrusViator
  creaturaIrrationalis := .panisSubstantia
  sacerdosVelPropheta  := .homo petrusViator
  -- Concept-locked Lexicon witnesses
  esseDivinum         := ⟨.deusActusPurus⟩
  naturaHumanaChristi := ⟨.homo christusViator⟩
  suppositumVerbi     := ⟨.deusActusPurus⟩
  ratioFiliationis    := ⟨"Filiatio"⟩
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predPaternitas :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .deusActusPurus ∧
        (r = .quoadPatremNaturalem ∨ r = .quoadPatremAdoptionis) }
  predPraedestSecQuid :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .homo christusViator ∧
        (r = .quoadPropriamRationemActus ∨ r = .quoadSusceptibilitatemNaturae) }
  predExemplar :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .homo christusViator ∧ r = .quoadTerminumEtEffectum }
  predCausa :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .homo christusViator ∧ r = .quoadTerminumEtEffectum }
  predAdoratioChristi :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .homo christusViator ∧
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
    { simpliciter  := fun x => x = .homo christusViator
      secundumQuid := fun r x =>
        (x = .homo christusViator ∧ r = .quoadPrincipalemEtPerfectivum) ∨
        (x = .homo petrusViator   ∧ r = .quoadDispositivumEtMinisteriale) }
  -- Question 23: De adoptione et filiatione Christi (aa. 1-4)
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
  -- Question 24: De praedestinatione Christi (aa. 1-4)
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
  -- Question 25: De adoratione Christi et sacrorum (aa. 1-6)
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
  -- Question 26: De mediatione Christi (aa. 1-2)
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
  -- Many-to-many *Disputatio* predicates
  obiectioHold  := fun _ _ => False
  sedContraHold := fun _ _ => True
  respondeoHold := fun _ => True
  responsioHold := fun a j => validResponsio a j = true
  nexusResolvit := fun n => n ∈ canonicalNexus

/-! ### `rfl` Unification Theorems With `Ω₀` -/

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

theorem witness_unifies_carrier : witnessState.U = EntitasUniversi := rfl

theorem witness_unifies_ontologia : witnessState.ontologia = omega0Ontologia := rfl

theorem witness_deus_gradus :
    witnessState.ontologia.gradus witnessState.deus =
      GradusEntis.actusPurusDeus := rfl

theorem witness_homoCumCaritate_gradus :
    witnessState.ontologia.gradus witnessState.homoCumCaritate =
      GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_petrus_personId : petrusViator.personId = 1 := rfl

theorem witness_paulus_personId : paulusViator.personId = 2 := rfl

/-! ### `@non_trivial_witness` & Distinctness Theorems (`|D| > 1`) -/

/--
@non_trivial_witness: The witness domain `EntitasUniversi` over `Ω₀` is strictly non-trivial
(`|D| > 1`), containing distinct rational agents (`petrusViator ≠ paulusViator`), distinct
Christological/priestly subjects (`christusUtHomo ≠ sacerdosVelPropheta`), and distinct
ontological grades (`deus ≠ creaturaIrrationalis`).
-/
theorem witness_domain_nontrivial_agents : petrusViator ≠ paulusViator := by decide

theorem witness_domain_nontrivial_homo :
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator := by decide

theorem witness_domain_nontrivial_subjects :
    witnessState.christusUtHomo ≠ witnessState.sacerdosVelPropheta ∧
    witnessState.sacerdosVelPropheta ≠ witnessState.creaturaRationalis ∧
    witnessState.deus ≠ witnessState.creaturaIrrationalis := by
  simp only [witnessState]
  decide

/-! ### Main Model Satisfaction Proof (`RespondeoBody witnessState`) -/

theorem witness_implicit_premises : ImplicitPremisesActive witnessState :=
  defaultIP_conjunction

theorem witness_disputatio_sound : DisputatioSound witnessState := by
  refine ⟨?_, ?_, ?_⟩
  · intro a i j h
    exact ⟨List.all_eq_true.mp canonicalNexus_all_valid ⟨a, i, some j, .refutedPremise⟩ h, id⟩
  · intro a i j h
    exact ⟨List.all_eq_true.mp canonicalNexus_all_valid ⟨a, i, some j, .distinguishedSecundumQuid⟩ h, id⟩
  · intro a i _
    exact ⟨trivial, id⟩

theorem witness_body_q23_a1 : Body_III_q23_a1 witnessState := by
  refine ⟨trivial, trivial, trivial, trivial, trivial, id, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q23_a2 : Body_III_q23_a2 witnessState := by
  refine ⟨trivial, trivial, trivial, trivial, id, trivial, ?_, ?_, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · exact ⟨rfl, Or.inl rfl⟩
  · exact ⟨rfl, Or.inr rfl⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q23_a3 : Body_III_q23_a3 witnessState := by
  refine ⟨trivial, ?_, ?_, ?_, id, trivial, trivial, id, trivial, trivial, ?_, ?_, ?_⟩
  · exact Or.inl ⟨rfl, rfl⟩
  · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
  · exact Or.inr (Or.inr ⟨rfl, rfl⟩)
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q23_a4 : Body_III_q23_a4 witnessState := by
  refine ⟨trivial, ?_, ?_, trivial, id, id, id, trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · exact Or.inl ⟨rfl, rfl⟩
  · simp only [witnessState, witnessDistinctioConceptualis]
    decide
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q24_a1 : Body_III_q24_a1 witnessState := by
  refine ⟨trivial, trivial, trivial, id, trivial, id, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q24_a2 : Body_III_q24_a2 witnessState := by
  refine ⟨trivial, trivial, id, id, trivial, ?_, ?_, ?_, ?_, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · intro h; rcases h.2 with h1 | h1 <;> cases h1
  · exact ⟨rfl, Or.inl rfl⟩
  · intro h; rcases h.2 with h1 | h1 <;> cases h1
  · exact ⟨rfl, Or.inr rfl⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q24_a3 : Body_III_q24_a3 witnessState := by
  refine ⟨?_, ?_, ?_, trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_, ?_, ?_⟩
  · intro h; cases h
  · intro h; cases h.2
  · exact ⟨rfl, rfl⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, validResponsio]

theorem witness_body_q24_a4 : Body_III_q24_a4 witnessState := by
  refine ⟨?_, ?_, ?_, trivial, trivial, trivial, trivial, ?_, ?_, ?_, ?_, ?_⟩
  · intro h; cases h
  · intro h; cases h.2
  · exact ⟨rfl, rfl⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · intro j m h
    have hv := List.all_eq_true.mp canonicalNexus_q24_a4_obj2_no_some ⟨id_III_q24_a4, 2, some j, m⟩ h
    simp [noSomeEdge] at hv
  · simp [witnessState, validResponsio]

theorem witness_body_q25_a1 : Body_III_q25_a1 witnessState := by
  refine ⟨trivial, trivial, trivial, trivial, ?_, ?_, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · exact ⟨rfl, Or.inl rfl⟩
  · exact ⟨rfl, Or.inr rfl⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q25_a2 : Body_III_q25_a2 witnessState := by
  refine ⟨trivial, trivial, trivial, id, trivial, trivial, trivial, trivial, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · intro j m h
    have hv := List.all_eq_true.mp canonicalNexus_q25_a2_obj2_no_some ⟨id_III_q25_a2, 2, some j, m⟩ h
    simp [noSomeEdge] at hv
  · intro j m h
    have hv := List.all_eq_true.mp canonicalNexus_q25_a2_obj3_no_some ⟨id_III_q25_a2, 3, some j, m⟩ h
    simp [noSomeEdge] at hv
  · simp [witnessState, validResponsio]
  · simp [witnessState, validResponsio]

theorem witness_body_q25_a3 : Body_III_q25_a3 witnessState := by
  refine ⟨?_, ?_, id, trivial, id, trivial, ?_, ?_, ?_, trivial, trivial, ?_, ?_, ?_, ?_⟩
  · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
  · simp only [witnessState, witnessDistinctioConceptualis]
    decide
  · intro h; cases h
  · intro h; cases h.2
  · exact ⟨rfl, rfl⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q25_a4 : Body_III_q25_a4 witnessState := by
  refine ⟨trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · intro h; cases h.2
  · exact ⟨rfl, rfl⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q25_a5 : Body_III_q25_a5 witnessState := by
  refine ⟨trivial, trivial, trivial, ?_, rfl, id, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q25_a6 : Body_III_q25_a6 witnessState := by
  refine ⟨trivial, rfl, ?_, trivial, trivial, trivial, id, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q26_a1 : Body_III_q26_a1 witnessState := by
  refine ⟨trivial, rfl, Or.inl ⟨rfl, rfl⟩, trivial, ?_, Or.inr ⟨rfl, rfl⟩, id, id, id, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q26_a2 : Body_III_q26_a2 witnessState := by
  refine ⟨trivial, trivial, id, trivial, trivial, trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

/-- Master soundness witness proving that `witnessState` over `Ω₀` satisfies the full
restrictive doctrine `RespondeoBody` of all 16 articles in `III_Q23_Q26_DeIncarnatione`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione.RespondeoBody witnessState := by
  exact ⟨witness_implicit_premises,
         witness_disputatio_sound,
         witness_body_q23_a1,
         witness_body_q23_a2,
         witness_body_q23_a3,
         witness_body_q23_a4,
         witness_body_q24_a1,
         witness_body_q24_a2,
         witness_body_q24_a3,
         witness_body_q24_a4,
         witness_body_q25_a1,
         witness_body_q25_a2,
         witness_body_q25_a3,
         witness_body_q25_a4,
         witness_body_q25_a5,
         witness_body_q25_a6,
         witness_body_q26_a1,
         witness_body_q26_a2⟩

/-- Smoke-test instantiation of the adjudicated full-cluster synthesis theorem on `witnessState`. -/
theorem witness_satisfies_completa :
    witnessState.adoptareConvenitTotiTrinitati ∧
    ¬ witnessState.christusFiliusAdoptivus ∧
    witnessState.christusSecundumQuodHomoPraedestinatus ∧
    witnessState.adoratioHumanitatisUtResAdorataEstLatria ∧
    witnessState.cultusBeataeVirginis ModusAdorationis.hyperdulia ∧
    witnessState.cultusReliquiarum ModusAdorationis.dulia ∧
    witnessState.christusMediatorSecundumQuodHomo ∧
    ¬ witnessState.christusMediatorSecundumQuodDeus ∧
    ImplicitPremisesActive witnessState :=
  doctrina_III_Q23_Q26_completa witnessState witness_satisfies_body

end FormalSumma.Models.III_Q23_Q26_DeIncarnationeModel
