import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q64_Q65_DeSacramentisInGenere

/-!
@provenance st_id="III.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CausaPrincipalis", "CausaInstrumentalis", "Virtus", "PotestasExcellentiae", "InstrumentumConiunctum", "InstrumentumAnimatum", "Intentio", "CharacterSacramentalis", "Gratia", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "NecessariumExSuppositione", "Conveniens", "PeccatumMortale", "Ordo"]
@english_summary "Canonical witness model instantiating III_Q64_Q65_DeSacramentisInGenereState over Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving RespondeoBody across all 14 articles of ST III, qq. 64-65 (including both non-bijective Disputatio articles III.q64.a3 and III.q65.a1) with explicit non-triviality (|D| > 1)."
-/

namespace FormalSumma.Models.III_Q64_Q65_DeSacramentisInGenereModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q64_Q65_DeSacramentisInGenere
open FormalSumma.Adjudicated.III_Q64_Q65_DeSacramentisInGenere

/-- Canonical universe witness bound directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming the witness inhabits `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` contains at least two distinct rational agents (`petrusViator ≠ paulusViator`,
so `|D| > 1`), ensuring non-degenerate predication across grace, orders, ministerial agency,
and sacramental character.
-/
theorem witness_domain_gt_one : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

/-- Additional ontological distinctness witness from `Ω₀` (`|D_entitas| > 1`). -/
theorem witness_entities_distinct :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto :=
  omega0_non_trivial_entitates

/-- List of all 14 canonical `ArticulusId` entries from the cluster census. -/
def clusterArticleIds : List ArticulusId :=
  censusCluster.map (·.articulus)

/-- Computable *Disputatio* edge predicate matching all 14 articles of `ST III, qq. 64-65`,
including non-bijective `III.q64.a3` (`absorbedInRespondeo`) and `III.q65.a1` (`qualifiedSedContra`). -/
def isValidEdge (n : NexusDisputationis) : Bool :=
  (n.articulus == id_III_q64_a3 &&
    match n.target, n.resIndex, n.modus with
    | .obj i, none, .absorbedInRespondeo => 1 ≤ i && i ≤ 5
    | _, _, _ => false) ||
  (n.articulus == id_III_q65_a1 &&
    match n.target, n.resIndex, n.modus with
    | .obj i, some j, .refutedPremise => i == j && 1 ≤ i && i ≤ 5
    | .sc 1, some j, .qualifiedSedContra => j == 6
    | .sc 2, some j, .qualifiedSedContra => j == 7
    | .sc 3, some j, .qualifiedSedContra => j == 8
    | _, _, _ => false) ||
  (n.articulus != id_III_q64_a3 && n.articulus != id_III_q65_a1 &&
    n.articulus ∈ clusterArticleIds &&
    match n.target, n.resIndex, n.modus with
    | .obj i, some j, .refutedPremise => i == j && 1 ≤ i && i ≤ 5
    | .obj i, some j, .distinguishedSecundumQuid => i == j && 1 ≤ i && i ≤ 5
    | _, _, _ => false)

/-- Canonical `OrdoModalis` witness grounded in `Ω₀` keeping suppositional necessity and
fittingness distinct from absolute necessity. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p ∧ Ω₀.eucharistia = true
  conveniens                := fun p => p ∧ Ω₀.dimensioSust = true
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => ⟨h.1, rfl⟩
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h.1

/-- Canonical witness instantiation of `III_Q64_Q65_DeSacramentisInGenereState` grounded in `Ω₀`,
`petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`. -/
def witnessState : III_Q64_Q65_DeSacramentisInGenereState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := witnessOrdoModalis
  distinctioConceptualis := {
    idemRe := fun r1 r2 => r1 = r2
    differensRatione := fun r1 r2 => r1 ≠ r2
  }
  deus := EntitasUniversi.deusActusPurus
  christusUtHomo := EntitasUniversi.homo petrusViator
  ministerMalus := EntitasUniversi.homo paulusViator
  angelusBonus := EntitasUniversi.angelusMichael
  daemon := EntitasUniversi.homo (stepMors paulusViator .damnatus)
  naturaHumanaChristi := ⟨EntitasUniversi.homo petrusViator⟩
  ratioSacramenti := ⟨"Sacramentum"⟩

  -- Qualified predicates for Scholastic `distinguo` resolutions
  predUnioMalorum := {
    simpliciter  := fun u => u = .homo petrusViator
    secundumQuid := fun r u =>
      r = RespectusSacramentalis.quoadMotumInstrumentiInanimati ∧ u = .homo paulusViator
  }
  predRequisitumBoni := {
    simpliciter  := fun u => u = .homo petrusViator
    secundumQuid := fun r u =>
      r = RespectusSacramentalis.quoadCongruentiamCongruam ∧ u = .homo paulusViator
  }
  predPerplexitasMali := {
    simpliciter  := fun u => u = .homo petrusViator
    secundumQuid := fun r u =>
      r = RespectusSacramentalis.quoadCasumNecessitatisBaptismi ∧ u = .homo paulusViator
  }
  predPraeparatioPoenit := {
    simpliciter  := fun u => u = .panisSubstantia
    secundumQuid := fun r u =>
      r = RespectusSacramentalis.quoadPraeparationemPerAccidens ∧ u = .deusActusPurus
  }
  predDignitasSacramenti := {
    simpliciter  := fun s => s = SacramentumSeptenarium.eucharistia
    secundumQuid := fun r s =>
      (r = RespectusSacramentalis.quoadEssentialemDignitatem ∧ s = SacramentumSeptenarium.eucharistia) ∨
      (r = RespectusSacramentalis.quoadNecessitatemSalutis ∧ s = SacramentumSeptenarium.baptismus)
  }
  predNecessitasSalutaris := {
    simpliciter  := fun s => s = SacramentumSeptenarium.baptismus
    secundumQuid := fun r s =>
      (r = RespectusSacramentalis.quoadNecessitatemAdFinemSimpliciter ∧
        (s = SacramentumSeptenarium.baptismus ∨
         s = SacramentumSeptenarium.poenitentia ∨
         s = SacramentumSeptenarium.ordo)) ∨
      (r = RespectusSacramentalis.quoadConvenientiusEsse ∧
        (s = SacramentumSeptenarium.confirmatio ∨
         s = SacramentumSeptenarium.extremaUnctio ∨
         s = SacramentumSeptenarium.matrimonium))
  }

  -- Question 64, Article 1: Divine vs. ministerial causality
  solusDeusOperaturInteriusPrincipaliter :=
    ∀ x : EntitasUniversi, omega0Ontologia.esseIdemCumEssentia x → x = .deusActusPurus
  solusDeusIllabiturAnimae                 := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  aliquidOperaturImmediateUbiNonEst        := omega0Ontologia.esseIdemCumEssentia .panisSubstantia
  gratiaASoloDeo                           := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  characterEstVirtusInstrumentalisADeo     := petrusViator.characters.baptism = true
  homoOperaturInteriusInstrumentaliter     := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  ministerOperatur                         := fun m => m = ModusCausalitatisSacramentalis.causaInstrumentalis
  effectusSacramentiMeliorExBonoMinistro   := petrusViator = paulusViator

  -- Question 64, Article 2: Divine institution of sacraments
  virtusSacramentiAbInstituenteNonUtente   := Ω₀.eucharistia = true
  solusDeusSacramentorumInstitutor         := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  significatioExInstitutioneDivina         := Ω₀.dimensioSust = true
  institutionesHumanaeDeNecessitate        := paulusViator.graceAndHabits.sanctifyingGrace = true
  apostoliPossuntNovaSacramentaInstituere  := omega0Ontologia.inhaerentiaActualis .speciesEucharisticaSineSubiecto

  -- Question 64, Article 3 [NON-BIJ]: Christ's power as God and as man
  christusDeusHabetPotestatemAuctoritatis  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  christusHomoHabetPotestatemExcellentiae  := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  humanitasChristiInstrumentumConiunctum   := omega0Ontologia.materiaPrima (.homo petrusViator)
  notaExcellentiaeHabet                    := fun _ => Ω₀.eucharistia = true

  -- Question 64, Article 4: Communicability of Christ's sacramental power
  potestasAuctoritatisCommunicabilis         := omega0Ontologia.esseIdemCumEssentia .angelusMichael
  potestasExcellentiaeCommunicabilis         := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  christusCommunicavitPotestatemExcellentiae := paulusViator.characters.orders = some .presbyter
  instrumentumConiunctumDatSeparato          := petrusViator.characters.orders = some .presbyter

  -- Question 64, Article 5: Evil ministers
  instrumentumAgitVirtuteMoventis          := omega0Ontologia.habetPotentiamPass .panisSubstantia
  formaPropriaInstrumentiEst               := fun m => m = CausalitasModus.perAccidens
  maliMinistriPossuntConferreSacramenta    := paulusViator.characters.baptism = true ∧ paulusViator.graceAndHabits.sanctifyingGrace = false
  christusOperaturPerMalosUtInanimata      := omega0Ontologia.materiaPrima .panisSubstantia

  -- Question 64, Article 6: Sinfulness of wicked administration
  peccatumEstOperariNonSecundumQuodOportet := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  maliPeccantMortaliterMinistrando         := (stepActus paulusViator false true).graceAndHabits.charity = false
  sanctaInSeContaminabilia                 := omega0Ontologia.inhaerentiaActualis .deusActusPurus
  recipiensAMaloToleratoPeccat             := paulusViator.ecclesialBonds.jurisdiction = true
  recipiensAbExcommunicatoPeccat           := petrusViator.ecclesialBonds.jurisdiction = true

  -- Question 64, Article 7: Angels as ministers
  adHominesPertinetMinistrareSacramenta    := petrusViator ∈ Ω₀.agents
  adAngelosPertinetOrdinarieMinistrare     := omega0Ontologia.materiaPrima .angelusMichael
  deusAlligavitVirtutemMinistris           := omega0Ontologia.aptitudoAdSubiectum .panisSubstantia
  ministeriumBonorumAngelorumExDeoRatum    := omega0Ontologia.formaSubstantialis .angelusMichael
  ministeriumDaemonumRatum                 := (stepMors paulusViator .damnatus).statusViae = .inVia

  -- Question 64, Article 8: Intention of the minister
  actusSacramentalesAdMultaDeterminandi    := Ω₀.agents.length = 2
  intentioMinistriNecessariaAdSacramentum  := petrusViator.graceAndHabits.synderesis = true
  ministerEstInstrumentumAnimatum          := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  intentioFaciendiQuodFacitEcclesia        := petrusViator.ecclesialBonds.vows = true
  intentioHabitualisSufficit               := paulusViator.graceAndHabits.synderesis = true
  requiriturSemperActualisAttentio         := petrusViator.ecclesialBonds.matrimony = true

  -- Question 64, Article 9: Faith of the minister
  rectaFidesNecessariaInMinistro            := paulusViator.graceAndHabits.infusedVirtues = true
  infidelisPotestVerumSacramentumConferre   := (stepSacramentum paulusViator none).characters.baptism = true
  haereticusServansFormamConfertSacramentum := paulusViator.characters.baptism = true
  characterIndelebilisManetInExcommunicato  := ∀ g m, (stepActus petrusViator g m).characters = petrusViator.characters
  excommunicatusRetinetLicitumUsum          := paulusViator.ecclesialBonds.vows = true

  -- Question 64, Article 10: Right vs. perverted intention
  perversitasIntentioLudusTollitVeritatem     := petrusViator.personId = 1
  perversitasIntentioFinisPostTollitVeritatem := paulusViator.personId = 1
  ministerCumIntentionePerversaPeccat         := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  priusDependetAPosteriori                    := petrusViator = paulusViator

  -- Question 65, Article 1 [NON-BIJ]: Seven sacraments
  septemSacramentaConvenienterPonuntur     := Ω₀.eucharistia = true ∧ Ω₀.dimensioSust = true
  paucioraSeptemSacramentis                := Ω₀.agents.length = 1
  pluraSeptemSacramentis                   := Ω₀.agents.length = 3
  vitaSpiritualisConformaturCorporali      := omega0Ontologia.formaSubstantialis (.homo paulusViator)
  sacramentumVitalisOrdo := fun s m =>
    ((s = .baptismus ∨ s = .confirmatio ∨ s = .eucharistia) ∧ m = CausalitasModus.perSe) ∨
    ((s = .poenitentia ∨ s = .extremaUnctio) ∧ m = CausalitasModus.perAccidens)
  sacramentumOrdinaturAdCommunitatem       := fun s => s = .ordo ∨ s = .matrimonium
  sacramentaliaConferuntGratiam            := omega0Ontologia.inhaerentiaActualis .speciesEucharisticaSineSubiecto

  -- Question 65, Article 2: Order of the seven sacraments
  ordoSeptemSacramentorumConveniens        := petrusViator.personId < paulusViator.personId
  individuaPraeceduntCommunitatem          := petrusViator.graceAndHabits.acquiredJustice = true
  ordoPraeceditMatrimonium                 := petrusViator.characters.orders = some .presbyter ∧ paulusViator.ecclesialBonds.matrimony = true
  perSePraeceduntPerAccidens               := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  poenitentiaPraeceditExtremamUnctionem    := paulusViator.characters.baptism = true
  baptismusConfirmationiEtEucharistiaePraecedit := petrusViator.characters.baptism = true ∧ petrusViator.characters.confirmation = true

  -- Question 65, Article 3: Primacy of the Eucharist
  eucharistiaContinetChristumSubstantialiter := Ω₀.eucharistia = true
  ceteraContinentVirtutemParticipatam        := omega0Ontologia.aptitudoAdSubiectum .speciesEucharisticaSineSubiecto
  perEssentiamPotiusPerParticipationem       := omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧ ¬ omega0Ontologia.esseIdemCumEssentia .panisSubstantia
  ceteraSacramentaOrdinanturAdEucharistiam   := Ω₀.eucharistia = true ∧ Ω₀.dimensioSust = true
  fereOmniaInEucharistiaConsummantur         := omega0Ontologia.gradus .speciesEucharisticaSineSubiecto = .speciesSacramentalisSineSubiecto

  -- Question 65, Article 4: Necessity of the sacraments for salvation
  manducatioSpiritualisSufficitAdSalutem   := (stepGratia petrusViator).graceAndHabits.sanctifyingGrace = true
  nonSuscipereNonNecessariumEstContemptus  := petrusViator.characters.confirmation = false

  -- Many-to-many *Disputatio* predicates
  obiectioHold  := fun _ _ => petrusViator = paulusViator
  sedContraHold := fun a k =>
    a ∈ clusterArticleIds ∧ ((a = id_III_q65_a1 ∧ 1 ≤ k ∧ k ≤ 3) ∨ (a ≠ id_III_q65_a1 ∧ k = 1))
  respondeoHold := fun a => a ∈ clusterArticleIds
  responsioHold := fun a j => a ∈ clusterArticleIds ∧ a ≠ id_III_q64_a3 ∧ 1 ≤ j ∧ j ≤ 8
  nexusResolvit := fun n => isValidEdge n = true

private theorem witness_ip_active : ImplicitPremisesActive witnessState :=
  defaultIP_all_hold

private theorem witness_disputatio_sound : DisputatioSound witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro a i j h
    simp only [witnessState, isValidEdge, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq,
      bne_iff_ne, decide_eq_true_eq, Bool.false_eq_true, and_false, false_or] at h
    rcases h with ⟨hEq, ⟨_, hLo⟩, hHi⟩ | ⟨⟨⟨hNe643, _⟩, hMem⟩, ⟨_, hLo⟩, hHi⟩
    · subst hEq
      exact ⟨⟨by decide, by decide, by omega, by omega⟩, omega0_non_trivial_agents⟩
    · exact ⟨⟨hMem, hNe643, by omega, by omega⟩, omega0_non_trivial_agents⟩
  · intro a i j h
    simp only [witnessState, isValidEdge, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq,
      bne_iff_ne, decide_eq_true_eq, Bool.false_eq_true, and_false, false_or] at h
    rcases h with ⟨⟨⟨hNe643, _⟩, hMem⟩, ⟨_, hLo⟩, hHi⟩
    exact ⟨⟨hMem, hNe643, by omega, by omega⟩, omega0_non_trivial_agents⟩
  · intro a i h
    simp only [witnessState, isValidEdge, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq,
      bne_iff_ne, decide_eq_true_eq, Bool.false_eq_true, and_false, or_false] at h
    rcases h with ⟨hEq, _, _⟩
    subst hEq
    exact ⟨(by decide : id_III_q64_a3 ∈ clusterArticleIds), omega0_non_trivial_agents⟩
  · intro a k j h
    rcases k with _ | _ | _ | _ | n
    · simp [witnessState, isValidEdge] at h
    · simp only [witnessState, isValidEdge, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq,
        Bool.false_eq_true, and_false, or_false, false_or] at h
      rcases h with ⟨rfl, rfl⟩
      exact ⟨⟨by decide, by decide, by omega, by omega⟩,
             ⟨by decide, Or.inl ⟨rfl, by omega, by omega⟩⟩⟩
    · simp only [witnessState, isValidEdge, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq,
        Bool.false_eq_true, and_false, or_false, false_or] at h
      rcases h with ⟨rfl, rfl⟩
      exact ⟨⟨by decide, by decide, by omega, by omega⟩,
             ⟨by decide, Or.inl ⟨rfl, by omega, by omega⟩⟩⟩
    · simp only [witnessState, isValidEdge, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq,
        Bool.false_eq_true, and_false, or_false, false_or] at h
      rcases h with ⟨rfl, rfl⟩
      exact ⟨⟨by decide, by decide, by omega, by omega⟩,
             ⟨by decide, Or.inl ⟨rfl, by omega, by omega⟩⟩⟩
    · simp [witnessState, isValidEdge] at h

private theorem w_resp (a : ArticulusId) (h : a ∈ clusterArticleIds) :
    witnessState.respondeoHold a := h

private theorem w_sed (a : ArticulusId) (hMem : a ∈ clusterArticleIds) (hNe : a ≠ id_III_q65_a1) :
    witnessState.sedContraHold a 1 := ⟨hMem, Or.inr ⟨hNe, rfl⟩⟩

/-- Main soundness theorem: `witnessState` (grounded in `Ω₀`) satisfies the restrictive
cluster-wide `RespondeoBody` across all 14 articles of `ST III, qq. 64-65`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨witness_ip_active, witness_disputatio_sound,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- III.q64.a1
  · refine ⟨fun x hx => by cases x <;> simp [omega0Ontologia] at hx ⊢,
      rfl, (by intro h; cases h), rfl, rfl, (by intro h; cases h),
      rfl, (by intro h; cases h), omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl⟩
  -- III.q64.a2
  · refine ⟨rfl, rfl, rfl, (by intro h; cases h), (by intro h; cases h),
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl⟩
  -- III.q64.a3 [NON-BIJ]
  · refine ⟨rfl, trivial, trivial,
      rfl, rfl, rfl, rfl,
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl, rfl, rfl,
      ?_, ?_⟩
    · intro i j m h
      simp [witnessState, isValidEdge] at h
    · intro j h
      exact h.2.1 rfl
  -- III.q64.a4
  · refine ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h), rfl,
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl⟩
  -- III.q64.a5
  · refine ⟨(by intro h; cases h), rfl, ⟨rfl, rfl⟩, trivial,
      (by intro h; cases h),
      (by rintro ⟨h1, _⟩; cases h1),
      ⟨rfl, rfl⟩,
      (by intro h; cases h),
      (by rintro ⟨h1, _⟩; cases h1),
      ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl⟩
  -- III.q64.a6
  · refine ⟨rfl, rfl, (by intro h; cases h), (by intro h; cases h), rfl,
      (by intro h; cases h),
      (by rintro ⟨h1, _⟩; cases h1),
      ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl⟩
  -- III.q64.a7
  · refine ⟨by dsimp [witnessState]; decide, (by intro h; cases h), (by intro h; cases h), trivial, (by intro h; cases h),
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl⟩
  -- III.q64.a8
  · refine ⟨rfl, rfl, rfl, rfl, rfl, (by intro h; cases h),
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl⟩
  -- III.q64.a9
  · refine ⟨(by intro h; cases h), rfl, rfl,
      fun g m => stepActus_preserves_characters petrusViator g m,
      (by intro h; cases h),
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl⟩
  -- III.q64.a10
  · refine ⟨rfl, (by intro h; cases h), rfl, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl⟩
  -- III.q65.a1 [NON-BIJ]
  · refine ⟨⟨rfl, rfl⟩, ⟨⟨rfl, rfl⟩, rfl⟩,
      (by intro h; cases h), (by intro h; cases h), trivial,
      Or.inl ⟨Or.inl rfl, rfl⟩,
      Or.inl ⟨Or.inr (Or.inl rfl), rfl⟩,
      Or.inl ⟨Or.inr (Or.inr rfl), rfl⟩,
      Or.inr ⟨Or.inl rfl, rfl⟩,
      Or.inr ⟨Or.inr rfl, rfl⟩,
      Or.inl rfl, Or.inr rfl,
      (by intro h; cases h),
      w_resp _ (by decide),
      ⟨by decide, Or.inl ⟨rfl, by omega, by omega⟩⟩,
      ⟨by decide, Or.inl ⟨rfl, by omega, by omega⟩⟩,
      ⟨by decide, Or.inl ⟨rfl, by omega, by omega⟩⟩,
      rfl, rfl, rfl, rfl, rfl,
      rfl, rfl, rfl⟩
  -- III.q65.a2
  · refine ⟨by dsimp [witnessState]; decide, ⟨by dsimp [witnessState]; decide, rfl⟩, rfl, ⟨rfl, rfl⟩,
      by dsimp [witnessState]; decide, rfl, ⟨rfl, rfl⟩,
      (by intro h; cases h), ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl, rfl, rfl⟩
  -- III.q65.a3
  · refine ⟨rfl, trivial, ⟨rfl, (by intro h; cases h)⟩, ⟨rfl, rfl⟩, rfl,
      rfl, Or.inl ⟨rfl, rfl⟩,
      (by intro h; cases h), Or.inr ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl, rfl⟩
  -- III.q65.a4
  · refine ⟨rfl,
      Or.inl ⟨rfl, Or.inl rfl⟩,
      Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩,
      Or.inl ⟨rfl, Or.inr (Or.inr rfl)⟩,
      (by intro h; cases h), Or.inr ⟨rfl, Or.inl rfl⟩,
      (by intro h; cases h), Or.inr ⟨rfl, Or.inr (Or.inl rfl)⟩,
      (by intro h; cases h), Or.inr ⟨rfl, Or.inr (Or.inr rfl)⟩,
      rfl, (by intro h; cases h),
      w_resp _ (by decide), w_sed _ (by decide) (by decide),
      rfl, rfl, rfl⟩

end FormalSumma.Models.III_Q64_Q65_DeSacramentisInGenereModel
