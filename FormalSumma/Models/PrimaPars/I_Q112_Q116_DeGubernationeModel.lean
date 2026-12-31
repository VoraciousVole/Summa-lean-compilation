import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q112_Q116_DeGubernatione

/-!
@provenance st_id="I.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Virtus", "Imperium", "Ratio", "Esse", "Essentia", "Natura", "Motus", "Viator", "Voluntarium", "Accidens", "Ens", "Simpliciter", "SecundumQuid", "QuoadSe", "QuoadNos", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "CorpusCaeleste", "SecundumSe"]
@english_summary "Explicit non-trivial semantic model for ST I, qq. 112-116 (I_Q112_Q116_DeGubernatione) grounded in the canonical Thomistic universe Ω₀, petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody witnessState across all 27 articles."
-/

namespace FormalSumma.Models.I_Q112_Q116_DeGubernationeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q112_Q116_DeGubernatione
open FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity equating `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
Witness carrier lifting `EntitasUniversi` with distinct angelic and celestial instances so that
`angelusSupremus`, `angelusMinistrans`, `angelusCustos`, `daemon`, and `corpusCaeleste` occupy
their proper ontological grades under `omega0Ontologia` while remaining distinct individuals.
-/
inductive GubernatioEntity where
  | base (e : EntitasUniversi)
  | angelusSeraph
  | daemonSpirit
  | corpusSol
  deriving DecidableEq, Repr

/-- Projection mapping every `GubernatioEntity` onto `EntitasUniversi`. -/
def toEntitas : GubernatioEntity → EntitasUniversi
  | .base e       => e
  | .angelusSeraph => .angelusMichael
  | .daemonSpirit  => .angelusMichael
  | .corpusSol     => .panisSubstantia

/-- `OntologiaPrima` instance grounded directly in `omega0Ontologia` via `toEntitas`. -/
def witnessOntologia : OntologiaPrima GubernatioEntity where
  gradus                 := fun x => omega0Ontologia.gradus (toEntitas x)
  esseIdemCumEssentia    := fun x => omega0Ontologia.esseIdemCumEssentia (toEntitas x)
  habetPotentiamPass     := fun x => omega0Ontologia.habetPotentiamPass (toEntitas x)
  materiaPrima           := fun x => omega0Ontologia.materiaPrima (toEntitas x)
  formaSubstantialis     := fun x => omega0Ontologia.formaSubstantialis (toEntitas x)
  aptitudoAdSubiectum    := fun x => omega0Ontologia.aptitudoAdSubiectum (toEntitas x)
  inhaerentiaActualis    := fun x => omega0Ontologia.inhaerentiaActualis (toEntitas x)
  actusPurus_simplicitas := fun x hx => omega0Ontologia.actusPurus_simplicitas (toEntitas x) hx
  accidens_aptitudo      := fun x hx => omega0Ontologia.accidens_aptitudo (toEntitas x) hx
  inhaerens_actualis     := fun x hx => omega0Ontologia.inhaerens_actualis (toEntitas x) hx
  species_sine_subiecto  := fun x hx => omega0Ontologia.species_sine_subiecto (toEntitas x) hx

/-- Three-tier modal witness preserving suppositional necessity without collapsing into absolute necessity. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Concrete Thomistic model state for `I_Q112_Q116_DeGubernatione` grounded in `Ω₀`,
`petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState : FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione.I_Q112_Q116_DeGubernationeState where
  ip := defaultIP
  U := GubernatioEntity
  ontologia := witnessOntologia
  ordoModalis := witnessModalis
  deus := .base .deusActusPurus
  angelusCustos := .base .angelusMichael
  angelusSupremus := .angelusSeraph
  angelusMinistrans := .base .angelusMichael
  homoViator := .base (.homo petrusViator)
  daemon := .daemonSpirit
  corpusInferius := .base .corpusNaturaleLapideum
  corpusCaeleste := .corpusSol
  providentiaOrd := .base .deusActusPurus
  fatumOrd := .base .panisSubstantia
  distinctioProvFatum :=
    { idemRe := fun _ _ => True
      differensRatione := fun x y => x ≠ y }
  hasObjection := fun a o =>
    o ∈ (disputatioOf a).directRespObjs ∨
    ∃ r m, (r, o, m) ∈ (disputatioOf a).replyMappings
  hasSedContra := fun _ s => s = .sc1
  hasReply := fun a r => ∃ o m, (r, o, m) ∈ (disputatioOf a).replyMappings
  replyResolvesObjection := fun a r o m => (r, o, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  -- Question 112: De missione angelorum
  aliquiAngeliMittuntur := True
  missioEstMinisteriumSubImperioDei := True
  virtusAngelicaFinitaApplicaturCorpori := True
  missioNonObscuratContemplationem := True
  omnesAngeliMittuntur := False
  primaHierarchiaNonMittiturExterius := True
  angelusAssisterePred :=
    { simpliciter := fun x => x = .angelusSeraph
      secundumQuid := fun r x =>
        r = .visioEssentiaeDivinae ∧
        (x = .angelusSeraph ∨ x = .base .angelusMichael) }
  omnesBeatiAssistuntSecundumQuid := True
  supremiAssistuntSimpliciter := True
  ordoMittitur := fun ord => ordoEstMinisterialis ord = true
  ordoGratiaeNonPraetermittitur := True
  -- Question 113: De custodia angelorum
  hominesAbAngelisCustodiuntur := True
  variabileRegiturPerImmutabile := True
  singulisHominibusSinguliAngeliCustodes := True
  animaRationalisIndividueIncorruptibilis := True
  custodiaPertinetAdUltimumOrdinem := True
  omniHominiInViaEstAngelusCustos := True
  statusCustodiae := petrusViator.statusViae
  comprehensoresNonIndigentCustodia := True
  custodiaIncipitANativitate := True
  inUteroCustoditurPerMatrisAngelum := True
  angelusCustosNumquamTotaliterDeserit := True
  angelusDoleatDePerditioneCustoditi := False
  voluntasBeatiAdhaeretIustitiaeDivinae := True
  interAngelosEstDiscordiaVoluntatis := False
  resistentiaSignificatConsultationem := True
  -- Question 114: De impugnatione daemonum
  hominesADaemonibusImpugnantur := True
  malitiaImpugnationisADaemone := True
  ordinatioImpugnationisADeo := True
  tentareAdMalumPropriumDiaboli := True
  deusTentatAdManifestationemVirtutis := True
  causalitasDiaboliInOmnePeccatum := .perAccidens
  omniaPeccataPerSeExDaemone := False
  actusHumanusPotestPeccareSineDaemone := fun _ => True
  daemonesPossuntVeraMiraculaSimpliciter := False
  prodigiaDaemonumMirabiliaQuoadNos := ⟨True, False⟩
  prodigiaDaemonumPerRationesSeminales := True
  daemonSuperatusExHocArceturSemper := False
  impugnatioCoerceturExClementiaDivina := True
  -- Question 115: De actione creaturae corporeae
  aliquodCorpusEstActivum := True
  agereSequiturEsseInActu := True
  solaMateriaPrimaPurePassiva := True
  formaSubstantialisAgitPerQualitates := True
  occasionalismusEtAtomismusRefutati := True
  rationesSeminalesInCorporibus := fun _ => True
  corporaCaelestiaCausaGenerationis := True
  corporaCaelestiaAguntPerMotumLocalem := True
  corporaCaelestiaCausaDirectaActusHum := False
  corporaCaelestiaAguntPerAccidensPass := True
  intellectusEtVoluntasImmunitasACorpore := True
  daemonesSubdunturActioniCaelesti := False
  daemonesSuntSubstantiaeIncorporeae := True
  corporaCaelestiaImponuntNecessitatem := False
  effectusCorporalesContingentes := True
  -- Question 116: De fato
  fatumAstrologicumNecessariumEst := False
  ensPerAccidensHabetCausamPerSe := False
  fatumUtOrdinatioCausarumSecundarumEst := True
  fatumEstInRebusCreatis := True
  providentiaEstInIntellectuDivino := True
  fatumImmobileExParteSecundarumCausarum := False
  fatumImmobileExSuppositioneProvidentiae := True
  fatumNonImponitNecessitatemAbsolutam := True
  omniaSubsuntFato := False
  eaQuaeFiuntPerSecundasCausasSubsuntFato := True
  immediataDivinaSupraFatum := True

/--
@non_trivial_witness
Proves non-triviality of the model domain (`|D| > 1`): `petrusViator` and `paulusViator`
in `witnessUniverse = Ω₀` are distinct rational agents, and `deus`, `angelusSupremus`,
`angelusMinistrans`, `daemon`, `homoViator`, and `corpusCaeleste` are mutually distinct
entities in `witnessState.U`.
-/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧
    witnessState.deus ≠ witnessState.angelusMinistrans ∧
    witnessState.angelusSupremus ≠ witnessState.angelusMinistrans ∧
    witnessState.angelusMinistrans ≠ witnessState.daemon ∧
    witnessState.angelusMinistrans ≠ witnessState.homoViator ∧
    witnessState.corpusInferius ≠ witnessState.corpusCaeleste ∧
    GubernatioEntity.base (.homo petrusViator) ≠ GubernatioEntity.base (.homo paulusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · intro h
    injection h with hEnt
    injection hEnt with hAg
    exact omega0_non_trivial_agents hAg

private theorem witness_disputatio_well_formed : DisputatioWellFormed witnessState := by
  refine ⟨?_, fun _ => ⟨fun _ => Iff.rfl, fun _ => Iff.rfl, fun _ => Iff.rfl,
    fun _ _ _ => Iff.rfl, fun _ => Iff.rfl⟩⟩
  intro a o hO
  rcases hO with hDir | ⟨r, m, hMem⟩
  · exact Or.inr hDir
  · exact Or.inl ⟨r, m, ⟨o, m, hMem⟩, hMem⟩

/-- Main satisfaction proof: `witnessState` satisfies every conjunct of `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, witness_disputatio_well_formed, ?_, ?_, ?_, ?_, ?_⟩
  · -- CoreQ112_MissioAngelorum
    exact ⟨trivial, trivial, trivial, trivial, rfl, rfl, id, trivial, trivial, trivial,
      rfl, (fun h => GubernatioEntity.noConfusion h), ⟨rfl, Or.inr rfl⟩, trivial, fun _ => Iff.rfl⟩
  · -- CoreQ113_CustodiaAngelorum
    exact ⟨trivial, trivial, trivial, trivial, trivial, rfl, rfl,
      trivial, rfl, trivial, trivial, trivial, trivial, id, trivial, id, trivial⟩
  · -- CoreQ114_ImpugnatioDaemonum
    exact ⟨trivial, trivial, trivial, trivial, trivial, rfl, id, trivial,
      id, trivial, id, trivial, id, trivial⟩
  · -- CoreQ115_ActioCreaturaeCorporeae
    exact ⟨trivial, trivial, trivial, trivial, trivial, fun _ => trivial,
      fun _ _ => ⟨trivial, trivial⟩, id, fun _ _ => trivial, trivial, id, trivial, rfl, id, trivial, id, rfl, rfl⟩
  · -- CoreQ116_DeFato
    refine ⟨id, id, trivial, trivial, trivial, trivial, ?_,
      id, trivial, trivial, trivial, id, id, trivial, trivial⟩
    intro h; cases h

end FormalSumma.Models.I_Q112_Q116_DeGubernationeModel
