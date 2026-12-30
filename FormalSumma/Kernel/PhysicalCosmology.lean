/-!
@provenance st_id="I.q32.a1" locus="ad2" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "GeneratioAequivoca", "AnimatioSuccessiva"]
@english_summary "Swappable PhysicalCosmology typeclass isolating 13th-century Aristotelian/Ptolemaic hypotheses (IP-PHYS-*) so core metaphysical, moral, and sacramental theorems can be tested for physics-invariance."
-/
namespace FormalSumma.Kernel

/-- Modular natural-philosophy hypotheses (isolated per `ST I, q. 32, a. 1, ad 2`). -/
class PhysicalCosmology where
  corpusCaelesteIncorruptibile : Prop
  motusOrbiumCaelestium        : Prop
  elementaQuattuorLocusNat     : Prop
  generatioAequivocaPossibilis : Prop
  animatioSuccessivaEmbryonis  : Prop

/-- 13th-century Aristotelian/Ptolemaic physical instantiation (`IP-PHYS-HISTORICAL`). -/
@[instance_reducible]
def AristotelianPtolemaicCosmology : PhysicalCosmology where
  corpusCaelesteIncorruptibile := True
  motusOrbiumCaelestium        := True
  elementaQuattuorLocusNat     := True
  generatioAequivocaPossibilis := True
  animatioSuccessivaEmbryonis  := True

/-- Detached modern physical baseline certifying invariance when medieval hypotheses fail (`IP-PHYS-DETACHED`). -/
@[instance_reducible]
def ModernDetachedCosmology : PhysicalCosmology where
  corpusCaelesteIncorruptibile := False
  motusOrbiumCaelestium        := False
  elementaQuattuorLocusNat     := False
  generatioAequivocaPossibilis := False
  animatioSuccessivaEmbryonis  := False

theorem cosmologia_mutabilis :
    @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
    ¬ @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology :=
  ⟨trivial, id⟩

end FormalSumma.Kernel
