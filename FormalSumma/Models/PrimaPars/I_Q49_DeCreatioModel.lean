import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q49_DeCreatio

/-!
@provenance st_id="I.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Accidens", "PerSe", "PerAccidens", "Ratio", "Virtus", "ActusPurus", "CausaEfficiens", "CausaMaterialis", "CausaFormalis", "CausaFinalis", "PotentiaPassiva", "Simpliciter", "SecundumQuid"]
@english_summary "Explicit non-trivial ω₀-grounded witness model for I_Q49_DeCreatio (ST I, q. 49, aa. 1-3: De causa mali), instantiating I_Q49_DeCreatioState over EntitasUniversi and omega0Ontologia and proving RespondeoBody."
-/

namespace FormalSumma.Models.I_Q49_DeCreatioModel

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q49_DeCreatio
open FormalSumma.Adjudicated.I_Q49_DeCreatio
open FormalSumma.Models

/-- Canonical Thomistic universe witness pinned directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional pinning of `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) carries at least two distinct rational agents (`petrusViator ≠ paulusViator`)
and distinct ontological grades in `EntitasUniversi`, preventing degenerate singleton collapse (`|D| > 1`).
-/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia ∧
    witnessUniverse.agents.length > 1 := by
  decide

/-- Non-collapsing three-tier modal structure witnessing suppositional necessity without absolute collapse. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Concrete `I_Q49_DeCreatioState` grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState : I_Q49_DeCreatioState where
  ip                              := defaultIP
  U                               := EntitasUniversi
  ontologia                       := omega0Ontologia
  ordoModalis                     := witnessOrdoModalis
  deus                            := .deusActusPurus
  hasObjection                    := fun a o => ∃ r m, (r, o, m) ∈ (disputatioOf a).replyMappings
  hasSedContra                    := fun _ sc => sc = .sc1
  hasReply                        := fun a r => ∃ o m, (r, o, m) ∈ (disputatioOf a).replyMappings
  replyResolvesObjection          := fun a r o m => (r, o, m) ∈ (disputatioOf a).replyMappings
  ens                             := fun _ => True
  bonum                           := fun _ => True
  malum                           := fun x => x = .homo paulusViator ∨ x = .panisSubstantia
  subiectumMali                   := fun c e => c = e ∧ (e = .homo paulusViator ∨ e = .panisSubstantia)
  defectusBoniDebiti              := fun x => x ≠ .deusActusPurus
  privatioFormae                  := fun x => x ≠ .deusActusPurus
  privatioOrdinisAdFinem          := fun x => x ≠ .deusActusPurus
  causaMali                       := fun c e => c = e ∧ (e = .homo paulusViator ∨ e = .panisSubstantia)
  causaMaliSecundumGenus          := fun g c e => match g with
    | .causaMaterialis => c = e ∧ (e = .homo paulusViator ∨ e = .panisSubstantia)
    | .causaFormalis   => False
    | .causaFinalis    => False
    | .causaEfficiens  => False
  causaMaliModus                  := fun _ _ m => m = CausalitasModus.perAccidens
  bonumCausaMaliQual              := ⟨fun _ => False, fun r _ => r = .perModumAgentisPerAccidens⟩
  defectusActionisExAgente        := fun x => x ≠ .deusActusPurus
  defectusEffectusExVirtute       := fun c e => c = e ∧ (e = .homo paulusViator ∨ e = .panisSubstantia)
  defectusVoluntatisQual          := ⟨fun _ => False, fun r _ => r = .nonConsideratioRegulaeAnteActum⟩
  creaturaRationalis              := fun x => match x with
    | .angelusMichael | .homo _ => True
    | _ => False
  bonumCausaContrariiSibi         := fun _ _ => False
  summaPerfectio                  := fun x => x = .deusActusPurus
  habetDefectum                   := fun x => x ≠ .deusActusPurus
  genusMali                       := fun g x => match g with
    | .malumCulpae  => x = .homo paulusViator
    | .malumPoenae  => False
    | .malumNaturae => x = .panisSubstantia
  deusCausaMali                   := fun g _ => match g with
    | .malumCulpae  => False
    | .malumPoenae  => True
    | .malumNaturae => True
  deusCausaMaliQual              := ⟨fun _ => False, fun r _ => r = .auctorMaliPoenae ∨ r = .exConsequentiOrdoUniversi⟩
  bonumOrdinisUniversi            := True
  requiritPossibiliaDeficere      := True
  ordoIustitiae                   := True
  causaSecundaDeficiens           := fun x => x ≠ .deusActusPurus
  habetEntitatemEtActionem        := fun _ => True
  reduciturInDeum                 := fun _ => True
  defectusExCausaSecunda          := fun x => x ≠ .deusActusPurus
  primaCausaOmniumBonorum         := fun x => x = .deusActusPurus
  bonumPerEssentiam               := fun x => x = .deusActusPurus
  summumMalum                     := fun _ => False
  primaCausaOmniumMalorum         := fun _ => False
  denominatioMali                 := fun m x => match m with
    | .perEssentiam                 => False
    | .perParticipationem           => False
    | .perPrivationemParticipationis => x = .homo paulusViator ∨ x = .panisSubstantia
  diminuitBonumNonConsumpsitTotum := fun x => x = .homo paulusViator ∨ x = .panisSubstantia
  siMalumIntegrumSeipsumDestruet  := True
  perAccidensPosteriorPerSe       := True
  privatioOpponiturPotentiae      := fun x => x ≠ .deusActusPurus
  privatioOpponiturActuiPuro      := False
  intensioPerRecessumNonAccessum  := True
  regressusInInfinitumMalorum     := False
  defectusInPaucioribusInNatura   := True

/-- `witnessState` satisfies the full adjudicated `RespondeoBody` across `I.q49.a1`..`I.q49.a3`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_⟩
  · refine ⟨fun _ _ _ _ => Iff.rfl, ?_, ?_, ?_, all_articles_bijective_disputatio⟩
    · refine ⟨⟨.res1, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.res2, .distinguishedSecundumQuid, by simp [disputatioOf]⟩,
              ⟨.res3, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.res4, .distinguishedSecundumQuid, by simp [disputatioOf]⟩,
              rfl,
              ⟨.obj1, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.obj2, .distinguishedSecundumQuid, by simp [disputatioOf]⟩,
              ⟨.obj3, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.obj4, .distinguishedSecundumQuid, by simp [disputatioOf]⟩⟩
    · refine ⟨⟨.res1, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.res2, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.res3, .refutedPremise, by simp [disputatioOf]⟩,
              rfl,
              ⟨.obj1, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.obj2, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.obj3, .refutedPremise, by simp [disputatioOf]⟩⟩
    · refine ⟨⟨.res1, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.res2, .distinguishedSecundumQuid, by simp [disputatioOf]⟩,
              ⟨.res3, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.res4, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.res5, .distinguishedSecundumQuid, by simp [disputatioOf]⟩,
              ⟨.res6, .distinguishedSecundumQuid, by simp [disputatioOf]⟩,
              rfl,
              ⟨.obj1, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.obj2, .distinguishedSecundumQuid, by simp [disputatioOf]⟩,
              ⟨.obj3, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.obj4, .refutedPremise, by simp [disputatioOf]⟩,
              ⟨.obj5, .distinguishedSecundumQuid, by simp [disputatioOf]⟩,
              ⟨.obj6, .distinguishedSecundumQuid, by simp [disputatioOf]⟩⟩
  · refine ⟨fun _ _ => trivial, ?_, fun _ _ _ => ⟨trivial, trivial⟩, ?_, fun _ _ _ _ h => h, ?_, ?_⟩
    · intro e he
      rcases he with rfl | rfl
      · refine ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h),
          ⟨.homo paulusViator, ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inl rfl⟩⟩⟩
      · refine ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h),
          ⟨.panisSubstantia, ⟨rfl, Or.inr rfl⟩, ⟨rfl, Or.inr rfl⟩⟩⟩
    · intro c e hc
      refine ⟨fun hs => hs, False.elim, False.elim, rfl, ?_, False.elim, rfl⟩
      intro hEq
      cases hEq
    · intro w _
      exact ⟨False.elim, rfl⟩
    · exact ⟨.homo paulusViator, .homo paulusViator, trivial, Or.inl rfl, ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inl rfl⟩⟩
  · refine ⟨rfl, rfl, fun h => h rfl, ?_, ?_, trivial, trivial, trivial, trivial, ?_⟩
    · intro x hx
      have hNe : x ≠ .deusActusPurus := by subst hx; intro h; cases h
      exact ⟨hNe, False.elim⟩
    · intro e _
      refine ⟨False.elim, fun hp => False.elim hp, fun hn => ⟨trivial, Or.inr rfl⟩⟩
    · intro a ha
      exact ⟨fun _ => trivial, ha⟩
  · refine ⟨rfl, rfl, fun _ h => h.1, fun _ h => h, ?_, ?_, trivial, trivial, fun _ h => h, False.elim, trivial, False.elim, trivial⟩
    · intro x
      exact ⟨False.elim, False.elim, fun hm => hm⟩
    · intro e he
      exact he

end FormalSumma.Models.I_Q49_DeCreatioModel
