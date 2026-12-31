import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.II_II_Q141_Q145_DeTemperantia

/-!
@provenance st_id="II-II.q141.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Vitium", "Insensibilitas", "Intemperantia", "Timiditas", "Verecundia", "Honestas", "DecorSpiritualis", "Tactus", "Gustus", "MediumRationis", "NecessitasPraesentisVitae", "BonumCommune", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "PerSe", "Voluntarium", "Conveniens"]
@english_summary "Wave 4 Tier-1 semantically deepened Adjudicated formalization of ST II-II, qq. 141-145 (De Temperantia, 21 articles), parameterized over carrier U with 100% rich typed fields, complete negatively-guarded 21-article Disputatio coverage, elimination of opaque q143.a1 Prop flags, and restoration of all 6 divergence commitments."
-/

namespace FormalSumma.Adjudicated.II_II_Q141_Q145_DeTemperantia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q141_Q145_DeTemperantia

/-! ### Complete 21-Article *Disputatio* Graph & Non-Bijective `II-II.q141.a1` Structure -/

/-- All 21 articles of `ST II-II, qq. 141-145` (*De Temperantia*) for complete *Disputatio* coverage. -/
inductive ArticulusTemperantiae where
  | q141_a1 | q141_a2 | q141_a3 | q141_a4 | q141_a5 | q141_a6 | q141_a7 | q141_a8
  | q142_a1 | q142_a2 | q142_a3 | q142_a4
  | q143_a1
  | q144_a1 | q144_a2 | q144_a3 | q144_a4
  | q145_a1 | q145_a2 | q145_a3 | q145_a4
  deriving DecidableEq, Repr

/-- Classification of *Disputatio* reply edges across `ST II-II, qq. 141-145`. -/
inductive GenusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Objections of `II-II.q141.a1` (*Utrum temperantia sit virtus*). -/
inductive Obj_q141_a1 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Replies (*ad*) of `II-II.q141.a1` (`3 RES` mapped many-to-many to `3 OBJ`). -/
inductive Res_q141_a1 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- `Option`-valued status annotation on `II-II.q141.a1` returning `some .refutedPremise`
    on active edges (`RES_1->OBJ_1`, `RES_2->OBJ_1/2/3`, `RES_3->OBJ_3`) and `none` on non-edges. -/
def disputatio_q141_a1_status (r : Res_q141_a1) (o : Obj_q141_a1) : Option GenusResponsionis :=
  match r, o with
  | .res1, .obj1 => some .refutedPremise
  | .res2, .obj1 => some .refutedPremise
  | .res2, .obj2 => some .refutedPremise
  | .res2, .obj3 => some .refutedPremise
  | .res3, .obj3 => some .refutedPremise
  | _, _         => none

/-- Explicit non-bijectivity proposition (both one-to-many and many-to-one witnesses) for an
    `Option`-valued `q141.a1` *Disputatio* map. -/
def disputatio_q141_a1_nonBijective
    (statusMap : Res_q141_a1 → Obj_q141_a1 → Option GenusResponsionis) : Prop :=
  (∃ r o1 o2, o1 ≠ o2 ∧ statusMap r o1 ≠ none ∧ statusMap r o2 ≠ none) ∧
  (∃ o r1 r2, r1 ≠ r2 ∧ statusMap r1 o ≠ none ∧ statusMap r2 o ≠ none)

/-- Proof that `disputatio_q141_a1_status` satisfies `disputatio_q141_a1_nonBijective`. -/
theorem disputatio_q141_a1_status_nonBijective :
    disputatio_q141_a1_nonBijective disputatio_q141_a1_status :=
  ⟨⟨.res2, .obj1, .obj2, by decide, by decide, by decide⟩,
   ⟨.obj1, .res1, .res2, by decide, by decide, by decide⟩⟩

/-- Exact `numObjections` count from `FormalSumma/Structure/SecundaSecundae.lean` across all 21 articles. -/
def canonNumObjections : ArticulusTemperantiae → Nat
  | .q141_a4 | .q144_a1 => 5
  | .q143_a1 | .q144_a2 | .q144_a3 | .q144_a4 | .q145_a1 => 4
  | _ => 3

/-- Exact `numSedContra` count from `FormalSumma/Structure/SecundaSecundae.lean` (`0` for `q143.a1`, `1` otherwise). -/
def canonNumSedContra : ArticulusTemperantiae → Nat
  | .q143_a1 => 0
  | _        => 1

/-- Complete, negatively-guarded `Option GenusResponsionis` edge table `(art, res, obj)` across all 21 articles. -/
def canonDisputatioEdge (a : ArticulusTemperantiae) (res obj : Nat) : Option GenusResponsionis :=
  match a with
  | .q141_a1 =>
      match res, obj with
      | 1, 1 | 2, 1 | 2, 2 | 2, 3 | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q141_a2 | .q142_a3 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q141_a4 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 5, 5 => some .refutedPremise
      | 4, 4 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q141_a5 | .q141_a6 | .q142_a2 =>
      match res, obj with
      | 1, 1 | 3, 3 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q141_a8 | .q145_a3 =>
      match res, obj with
      | 1, 1 | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q144_a1 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 | 5, 5 => some .refutedPremise
      | _, _ => none
  | .q144_a2 =>
      match res, obj with
      | 1, 1 | 2, 2 | 4, 4 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q143_a1 | .q144_a3 | .q144_a4 | .q145_a1 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 => some .refutedPremise
      | _, _ => none
  | _ =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none

/-! ### Domain Taxonomies Reconciling BlindA & BlindB -/

/-- Scholastic respect qualifiers for virtue predication in temperance and shamefacedness (`q141.a1-2`, `q144.a1`). -/
inductive RespectusTemperantiae where
  | utModeratioGeneralis
  | utPassioLaudabilisLarge
  deriving DecidableEq, Repr

/-- Concupiscible passions ordered by temperance (`q141.a3`). -/
inductive PassioConcupiscibilis where
  | concupiscentia
  | delectatio
  | tristitiaExAbsentia
  deriving DecidableEq, Repr

/-- Direct vs. indirect relation of temperance to sensible passions (`q141.a3`). -/
inductive OrdoAdPassionem where
  | directePerSe
  | indirecteExConsequenti
  deriving DecidableEq, Repr

/-- Exterior senses evaluated when delimiting temperance's proper matter (`II-II.q141.aa.4-5`). -/
inductive SensusExterior where
  | tactus
  | gustusQuaTactus
  | gustusQuaDiscretorSaporum
  | olfactus
  | visus
  | auditus
  deriving DecidableEq, Repr

/-- Classification of exterior senses relative to temperance's matter (`q141.aa.4-5`). -/
inductive OrdoMateriaeSensus where
  | materiaPrincipalisPerSe
  | materiaAdiunctaUtTactus
  | participatioSecundariaAdTactum
  | exclusaAMateriaPropria
  deriving DecidableEq, Repr

/-- Teleological rule measuring temperate use (`q141.a6`). -/
inductive RegulaTemperantiae where
  | necessitasPraesentisVitae
  | superfluitasVoluptatis
  deriving DecidableEq, Repr

/-- Cardinal virtues compared for relative excellence (`II-II.q141.aa.7-8`). -/
inductive VirtusCardinalis where
  | prudentia
  | iustitia
  | fortitudo
  | temperantia
  deriving DecidableEq, Repr

/-- Dedicated respect qualifier for cardinal-virtue excellence (`II-II.q141.a8, ad 3`). -/
inductive RespectusPraecellentiae where
  | quoadBonumCommuneDivinumVelCivile
  | quoadRefrenationemVehementium
  deriving DecidableEq, Repr

/-- Dedicated axis type for comparing vices of cowardice and intemperance (`II-II.q142.a3`). -/
inductive RespectusComparationisVitii where
  | exParteMateriae
  | exParteVoluntarii
  deriving DecidableEq, Repr

/-- Characteristic marks of vices opposed to temperance (`II-II.q142.aa.1-4`). -/
inductive NotaVitiiTemperantiae where
  | contraOrdinemNaturaeConservativae
  | similitudoPuerilisIndisciplinata
  | augmentumSineRefrenatione
  | obscuratioLuminisRationis
  | assimilatioBrutisMaximeOpprobriosa
  deriving DecidableEq, Repr

/-- Threefold taxonomy of parts of a cardinal virtue (`II-II.q143.a1`). -/
inductive GenusPartisVirtutis where
  | integralis
  | subiectiva
  | potentialis
  deriving DecidableEq, Repr

/-- Concrete 11-constructor enumeration of all parts of temperance (`II-II.q143.a1`). -/
inductive ParsTemperantiae where
  | verecundia
  | honestas
  | abstinentia
  | sobrietas
  | castitas
  | pudicitia
  | continentia
  | humilitas
  | mansuetudo
  | clementia
  | modestia
  deriving DecidableEq, Repr

/-- Witnesses before whom reproach is weighed (`II-II.q144.a3`). -/
inductive GenusTestisVerecundiae where
  | coniunctiEtSapientes
  | ignotiAutNulliusAuctoritatis
  deriving DecidableEq, Repr

/-- Dedicated respect qualifier for the virtuous person's relation to shame (`II-II.q144.a4`). -/
inductive RespectusViriVirtuosi where
  | exSuppositioneTurpis
  deriving DecidableEq, Repr

/-- Threefold division of the good (`II-II.q145.a3`). -/
inductive RatioBoni where
  | honestum
  | utile
  | delectabile
  deriving DecidableEq, Repr

/-- Canonical total partition map assigning each of the 11 parts of temperance to its genus. -/
def canonicaGenusPartis : ParsTemperantiae → GenusPartisVirtutis
  | .verecundia  => .integralis
  | .honestas    => .integralis
  | .abstinentia => .subiectiva
  | .sobrietas   => .subiectiva
  | .castitas    => .subiectiva
  | .pudicitia   => .subiectiva
  | .continentia => .potentialis
  | .humilitas   => .potentialis
  | .mansuetudo  => .potentialis
  | .clementia   => .potentialis
  | .modestia    => .potentialis

/-! ### Semantically Deepened Typed State Record (`100%` Rich Non-`Prop` Fields) -/

/--
Typed state record for `ST II-II, qq. 141-145` (`De Temperantia`) over carrier `(U : Type)`.
Eliminates the 3 rejected opaque `Prop` flags in `q143.a1`; every field is a rich non-`Prop`
typed operator, function, relation, or enum value (zero `QualifiedPred α α` conflations, zero unused fields).
-/
structure II_II_Q141_Q145_DeTemperantiaState (U : Type) where
  ip          : ImplicitPremisesII_II_Q141_Q145_DeTemperantia
  ordoModalis : OrdoModalis

  -- Complete 21-article negatively-guarded Disputatio graph + Option-valued non-bijective q141.a1 map
  numObjections          : ArticulusTemperantiae → Nat
  numSedContra           : ArticulusTemperantiae → Nat
  disputatioEdge         : ArticulusTemperantiae → Nat → Nat → Option GenusResponsionis
  disputatioQ141A1Status : Res_q141_a1 → Obj_q141_a1 → Option GenusResponsionis

  -- Q141: De temperantia (aa. 1-8)
  estTemperantia             : U → Prop
  estVirtusQual              : QualifiedPred U RespectusTemperantiae
  estVirtusSpecialis         : U → Prop
  moderatMotusContraRationem : U → Prop
  inclinatAdBonumRationis    : U → Prop
  mediumVirtutis             : U → MediumVirtutis
  ordoPassionis              : U → PassioConcupiscibilis → OrdoAdPassionem
  ordoSensus                 : SensusExterior → OrdoMateriaeSensus
  regulaUsus                 : U → RegulaTemperantiae
  conservatVitamIndividuiEtSpeciei : RegulaTemperantiae → Prop
  estCardinalis              : VirtusCardinalis → Bool
  adBonumCommune             : VirtusCardinalis → Prop
  adBonumPrivatum            : VirtusCardinalis → Prop
  minimaInterCardinales      : VirtusCardinalis → Prop
  superatSimpliciter         : VirtusCardinalis → VirtusCardinalis → Prop
  praecellentiaVirtutis      : QualifiedPred VirtusCardinalis RespectusPraecellentiae

  -- Q142: De vitiis oppositis temperantiae (aa. 1-4)
  insensibilitas        : U
  intemperantia         : U
  timiditas             : U
  estVitiumCulpae       : U → Prop
  habetNotamVitii       : U → NotaVitiiTemperantiae → Prop
  graviusVitium         : QualifiedPred U RespectusComparationisVitii
  estVoluntarium        : U → Prop
  magisVoluntarium      : U → U → Prop
  fugaPericuliMaximi    : U → Prop

  -- Q143: De partibus temperantiae (a. 1 — total 11-part classifier, zero opaque Prop flags!)
  genusPartis : ParsTemperantiae → GenusPartisVirtutis

  -- Q144: De verecundia (aa. 1-4)
  verecundia                       : U
  estPassioLaudabilis              : U → Prop
  obiectumVerecundiaeGenus         : U → GenusActus
  magisVerecundaturCoram           : GenusTestisVerecundiae → Bool
  estVirVirtuosus                  : U → Prop
  habetActumTurpem                 : U → Prop
  potestVerecundari                : QualifiedPred U RespectusViriVirtuosi
  recederetATurpitudineSiAccideret : U → Prop

  -- Q145: De honestate (aa. 1-4)
  honestas                         : U
  estStatusHonorabilis             : U → Prop
  estDecorSpiritualis              : U → Prop
  consistitInProportioneEtClaritate : U → Prop
  distinctioHonestasVirtus         : DistinctioReEtRatione U
  analogiaHonestatis               : AnalogiaEntis
  distinctioBonorum                : DistinctioReEtRatione RatioBoni
  estPerSeAppetendum               : RatioBoni → Prop
  estPropterAliudAppetendum        : RatioBoni → Prop
  estQuietatioAppetitus            : RatioBoni → Prop
  opponiturMaximeDecori            : U → Prop
  causaHonestatisAdTemperantiam    : CausalitasModus

/-! ### Modular Doctrinal Sub-Clauses & Restrictive `RespondeoBody` -/

/-- Complete negatively-guarded 21-article *Disputatio* soundness + `Option`-typed non-bijective `q141.a1`. -/
def DisputatioClusterSound {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  (∀ a : ArticulusTemperantiae, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusTemperantiae, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusTemperantiae, ∀ r o : Nat, M.disputatioEdge a r o = canonDisputatioEdge a r o) ∧
  (∀ r : Res_q141_a1, ∀ o : Obj_q141_a1, M.disputatioQ141A1Status r o = disputatio_q141_a1_status r o) ∧
  disputatio_q141_a1_nonBijective M.disputatioQ141A1Status

/-- Bundle of all five unstated bridge premises required across `ST II-II, qq. 141-145`. -/
def ImplicitPremisesSound {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  M.ip.ip_1411_moderatio_rationis_et_primatus_tactus ∧
  M.ip.ip_1412_regula_necessitatis_et_bonum_commune ∧
  M.ip.ip_1421_ordo_delectationis_voluntarium_et_partes ∧
  M.ip.ip_1441_verecundia_passio_et_suppositio_virtuosi ∧
  M.ip.ip_1451_honestas_decor_et_distinctio_bonorum

/-- Core doctrinal conjunction for `ST II-II, q. 141` (`aa. 1-8`). -/
def Q141Doctrina {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  -- q141.a1 & a2
  ((∃ t, M.estTemperantia t) ∧
   (∀ t, M.estTemperantia t →
      M.estVirtusQual.simpliciter t ∧
      M.estVirtusQual.secundumQuid .utModeratioGeneralis t ∧
      M.estVirtusSpecialis t ∧
      M.moderatMotusContraRationem t ∧
      M.inclinatAdBonumRationis t ∧
      M.mediumVirtutis t = .mediumRationis)) ∧
  -- q141.a3
  (∀ t, M.estTemperantia t →
      M.ordoPassionis t .concupiscentia = .directePerSe ∧
      M.ordoPassionis t .delectatio = .directePerSe ∧
      M.ordoPassionis t .tristitiaExAbsentia = .indirecteExConsequenti) ∧
  -- q141.a4 & a5
  (M.ordoSensus .tactus = .materiaPrincipalisPerSe ∧
   M.ordoSensus .gustusQuaTactus = .materiaAdiunctaUtTactus ∧
   M.ordoSensus .gustusQuaDiscretorSaporum = .exclusaAMateriaPropria ∧
   M.ordoSensus .visus = .participatioSecundariaAdTactum ∧
   M.ordoSensus .auditus = .participatioSecundariaAdTactum ∧
   M.ordoSensus .olfactus = .participatioSecundariaAdTactum) ∧
  -- q141.a6
  ((∀ t, M.estTemperantia t → M.regulaUsus t = .necessitasPraesentisVitae) ∧
   M.conservatVitamIndividuiEtSpeciei .necessitasPraesentisVitae ∧
   ¬ M.conservatVitamIndividuiEtSpeciei .superfluitasVoluptatis ∧
   M.ordoModalis.conveniens (M.conservatVitamIndividuiEtSpeciei .necessitasPraesentisVitae) ∧
   ¬ M.ordoModalis.necessariumAbsolute (M.conservatVitamIndividuiEtSpeciei .necessitasPraesentisVitae)) ∧
  -- q141.a7 & a8
  ((∀ c : VirtusCardinalis, M.estCardinalis c = true) ∧
   M.adBonumCommune .iustitia ∧
   M.adBonumCommune .prudentia ∧
   M.adBonumCommune .fortitudo ∧
   ¬ M.adBonumCommune .temperantia ∧
   M.adBonumPrivatum .temperantia ∧
   M.minimaInterCardinales .temperantia ∧
   (∀ c : VirtusCardinalis, c ≠ .temperantia →
      ¬ M.minimaInterCardinales c ∧ M.superatSimpliciter c .temperantia) ∧
   ¬ M.praecellentiaVirtutis.simpliciter .temperantia ∧
   M.praecellentiaVirtutis.secundumQuid .quoadRefrenationemVehementium .temperantia)

/-- Core doctrinal conjunction for `ST II-II, q. 142` (`aa. 1-4`). -/
def Q142Doctrina {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  -- q142.a1
  (M.estVitiumCulpae M.insensibilitas ∧
   M.habetNotamVitii M.insensibilitas .contraOrdinemNaturaeConservativae) ∧
  -- q142.a2
  (M.estVitiumCulpae M.intemperantia ∧
   M.habetNotamVitii M.intemperantia .similitudoPuerilisIndisciplinata ∧
   M.habetNotamVitii M.intemperantia .augmentumSineRefrenatione) ∧
  -- q142.a3
  (M.estVitiumCulpae M.timiditas ∧
   M.estVoluntarium M.timiditas ∧
   M.estVoluntarium M.intemperantia ∧
   M.fugaPericuliMaximi M.timiditas ∧
   ¬ M.fugaPericuliMaximi M.intemperantia ∧
   M.graviusVitium.secundumQuid .exParteMateriae M.timiditas ∧
   ¬ M.graviusVitium.secundumQuid .exParteMateriae M.intemperantia ∧
   M.graviusVitium.secundumQuid .exParteVoluntarii M.intemperantia ∧
   ¬ M.graviusVitium.secundumQuid .exParteVoluntarii M.timiditas ∧
   M.magisVoluntarium M.intemperantia M.timiditas ∧
   ¬ M.magisVoluntarium M.timiditas M.intemperantia) ∧
  -- q142.a4
  (M.habetNotamVitii M.intemperantia .obscuratioLuminisRationis ∧
   M.habetNotamVitii M.intemperantia .assimilatioBrutisMaximeOpprobriosa)

/-- Core doctrinal conjunction for `ST II-II, q. 143` (`a. 1` — total 11-part classifier). -/
def Q143Doctrina {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  ∀ p : ParsTemperantiae, M.genusPartis p = canonicaGenusPartis p

/-- Core doctrinal conjunction for `ST II-II, q. 144` (`aa. 1-4`). -/
def Q144Doctrina {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  -- q144.a1
  (M.estPassioLaudabilis M.verecundia ∧
   ¬ M.estVirtusQual.simpliciter M.verecundia ∧
   M.estVirtusQual.secundumQuid .utPassioLaudabilisLarge M.verecundia) ∧
  -- q144.a2
  (M.obiectumVerecundiaeGenus M.verecundia = .actusHumanus) ∧
  -- q144.a3
  (M.magisVerecundaturCoram .coniunctiEtSapientes = true ∧
   M.magisVerecundaturCoram .ignotiAutNulliusAuctoritatis = false) ∧
  -- q144.a4
  ((∃ v, M.estVirVirtuosus v) ∧
   (∀ v, M.estVirVirtuosus v →
      ¬ M.habetActumTurpem v ∧
      ¬ M.potestVerecundari.simpliciter v ∧
      M.potestVerecundari.secundumQuid .exSuppositioneTurpis v ∧
      M.ordoModalis.necessariumExSuppositione (M.recederetATurpitudineSiAccideret v) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.recederetATurpitudineSiAccideret v)))

/-- Core doctrinal conjunction for `ST II-II, q. 145` (`aa. 1-4`). -/
def Q145Doctrina {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  -- q145.a1
  (M.estStatusHonorabilis M.honestas ∧
   (∀ t, M.estTemperantia t →
      M.distinctioHonestasVirtus.idemRe M.honestas t ∧
      M.distinctioHonestasVirtus.differensRatione M.honestas t)) ∧
  -- q145.a2
  (M.estDecorSpiritualis M.honestas ∧
   M.consistitInProportioneEtClaritate M.honestas ∧
   (M.analogiaHonestatis = .analogiaAttributionis ∨
    M.analogiaHonestatis = .analogiaProportionalitatis)) ∧
  -- q145.a3
  ((∀ a b : RatioBoni, M.distinctioBonorum.idemRe a b) ∧
   (∀ a b : RatioBoni, a ≠ b → M.distinctioBonorum.differensRatione a b) ∧
   M.estPerSeAppetendum .honestum ∧
   ¬ M.estPerSeAppetendum .utile ∧
   M.estPropterAliudAppetendum .utile ∧
   ¬ M.estPropterAliudAppetendum .honestum ∧
   M.estQuietatioAppetitus .delectabile) ∧
  -- q145.a4
  (M.opponiturMaximeDecori M.intemperantia ∧
   M.causaHonestatisAdTemperantiam = .perSe ∧
   M.ordoModalis.conveniens (M.genusPartis .honestas = .integralis))

/-- Restrictive `RespondeoBody` conjoining negatively-guarded 21-article *Disputatio* soundness,
    all five isolated bridge premises, and all doctrinal clauses across `qq. 141-145`. -/
def RespondeoBody {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  DisputatioClusterSound M ∧
  ImplicitPremisesSound M ∧
  Q141Doctrina M ∧
  Q142Doctrina M ∧
  Q143Doctrina M ∧
  Q144Doctrina M ∧
  Q145Doctrina M

/-! ### Twenty-One Adjudicated Article Theorems (`II-II.q141.a1` .. `II-II.q145.a4`) -/

/--
@provenance st_id="II-II.q141.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Ratio", "Motus", "MediumRationis", "MediumRei", "RefutatioPraemissae"]
@english_summary "Temperance is a virtue simpliciter (estVirtusQual.simpliciter) moderating sensible motions according to mediumRationis (distinct from mediumRei), with an Option-valued non-bijective Disputatio status map (none on non-edges, some refutedPremise on active edges) and explicit nonBijective witness."
-/
theorem thm_II_II_q141_a1 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    (∀ t, M.estTemperantia t →
      M.estVirtusQual.simpliciter t ∧
      M.moderatMotusContraRationem t ∧
      M.inclinatAdBonumRationis t ∧
      M.mediumVirtutis t = .mediumRationis ∧
      M.mediumVirtutis t ≠ .mediumRei) ∧
    M.disputatioQ141A1Status .res1 .obj1 = some .refutedPremise ∧
    M.disputatioQ141A1Status .res2 .obj1 = some .refutedPremise ∧
    M.disputatioQ141A1Status .res2 .obj2 = some .refutedPremise ∧
    M.disputatioQ141A1Status .res2 .obj3 = some .refutedPremise ∧
    M.disputatioQ141A1Status .res3 .obj3 = some .refutedPremise ∧
    M.disputatioQ141A1Status .res1 .obj2 = none ∧
    M.disputatioQ141A1Status .res1 .obj3 = none ∧
    M.disputatioQ141A1Status .res3 .obj1 = none ∧
    M.disputatioQ141A1Status .res3 .obj2 = none ∧
    disputatio_q141_a1_nonBijective M.disputatioQ141A1Status ∧
    M.disputatioEdge .q141_a1 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q141_a1 1 2 = none := by
  rcases hB with ⟨⟨_, _, hEdge, hStat, hNonBij⟩, ⟨hIP1411, _⟩, ⟨⟨_, hT⟩, _⟩, _⟩
  have hBr := bridge_ip_1411_moderatio_et_tactus M.ip hIP1411
  refine ⟨?_, hStat .res1 .obj1, hStat .res2 .obj1, hStat .res2 .obj2,
    hStat .res2 .obj3, hStat .res3 .obj3, hStat .res1 .obj2, hStat .res1 .obj3,
    hStat .res3 .obj1, hStat .res3 .obj2, hNonBij,
    hEdge .q141_a1 2 2, hEdge .q141_a1 1 2⟩
  intro t ht
  rcases hT t ht with ⟨hSimp, _, _, hMod, hInc, hMed⟩
  refine ⟨hSimp, hMod, hInc, hMed, ?_⟩
  rw [hMed]; exact hBr.1

/--
@provenance st_id="II-II.q141.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Simpliciter", "SecundumQuid", "Moderatio"]
@english_summary "Taken broadly as moderation, temperance is a general condition secundum quid; properly, it is a special virtue simpliciter (RES_1 and RES_3 distinguished secundum quid)."
-/
theorem thm_II_II_q141_a2 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    (∀ t, M.estTemperantia t →
      M.estVirtusQual.simpliciter t ∧
      M.estVirtusQual.secundumQuid .utModeratioGeneralis t ∧
      M.estVirtusSpecialis t) ∧
    M.disputatioEdge .q141_a2 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q141_a2 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q141_a2 1 2 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, _, ⟨⟨_, hT⟩, _⟩, _⟩
  exact ⟨fun t ht => ⟨(hT t ht).1, (hT t ht).2.1, (hT t ht).2.2.1⟩,
    hEdge .q141_a2 1 1, hEdge .q141_a2 3 3, hEdge .q141_a2 1 2⟩

/--
@provenance st_id="II-II.q141.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Concupiscentia", "Delectatio", "Tristitia", "Motus"]
@english_summary "Temperance concerns desires and pleasures directly per se, and sorrows from their absence indirectly ex consequenti."
-/
theorem thm_II_II_q141_a3 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    (∀ t, M.estTemperantia t →
      M.ordoPassionis t .concupiscentia = .directePerSe ∧
      M.ordoPassionis t .delectatio = .directePerSe ∧
      M.ordoPassionis t .tristitiaExAbsentia = .indirecteExConsequenti) ∧
    M.disputatioEdge .q141_a3 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q141_a3 2 1 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, _, h141, _⟩
  exact ⟨h141.2.1, hEdge .q141_a3 1 1, hEdge .q141_a3 2 1⟩

/--
@provenance st_id="II-II.q141.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Delectatio", "Tactus", "Natura", "PerSe"]
@english_summary "Temperance is primarily and per se about pleasures of touch, while sight, hearing, and smell participate only secondarily in relation to touch (5 OBJ, 1 SC, 5 RES, RES_4 distinguished secundum quid)."
-/
theorem thm_II_II_q141_a4 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.ordoSensus .tactus = .materiaPrincipalisPerSe ∧
    M.ordoSensus .visus = .participatioSecundariaAdTactum ∧
    M.ordoSensus .auditus = .participatioSecundariaAdTactum ∧
    M.ordoSensus .olfactus = .participatioSecundariaAdTactum ∧
    M.numObjections .q141_a4 = 5 ∧
    M.disputatioEdge .q141_a4 4 4 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q141_a4 6 6 = none := by
  rcases hB with ⟨⟨hNObj, _, hEdge, _⟩, _, h141, _⟩
  rcases h141.2.2.1 with ⟨hT, _, _, hV, hA, hO⟩
  exact ⟨hT, hV, hA, hO, hNObj .q141_a4, hEdge .q141_a4 4 4, hEdge .q141_a4 6 6⟩

/--
@provenance st_id="II-II.q141.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Gustus", "Tactus", "Delectatio", "SecundumQuid", "SecundumSe"]
@english_summary "Temperance concerns taste not as discerning flavors, but as an adjunct tactile contact in nourishment (RES_2 -> OBJ_2 distinguished secundum quid)."
-/
theorem thm_II_II_q141_a5 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.ordoSensus .gustusQuaTactus = .materiaAdiunctaUtTactus ∧
    M.ordoSensus .gustusQuaDiscretorSaporum = .exclusaAMateriaPropria ∧
    M.ordoSensus .gustusQuaTactus ≠ M.ordoSensus .gustusQuaDiscretorSaporum ∧
    M.disputatioEdge .q141_a5 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q141_a5 1 2 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, _, h141, _⟩
  rcases h141.2.2.1 with ⟨_, hGT, hGS, _⟩
  refine ⟨hGT, hGS, ?_, hEdge .q141_a5 2 2, hEdge .q141_a5 1 2⟩
  rw [hGT, hGS]; decide

/--
@provenance st_id="II-II.q141.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["RegulaTemperantiae", "NecessitasPraesentisVitae", "Conveniens", "Possibile", "Ratio"]
@english_summary "The rule of temperance is measured by the fitting necessity of the present life (conveniens, hence possibile, distinct from necessariumAbsolute)."
-/
theorem thm_II_II_q141_a6 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    (∀ t, M.estTemperantia t → M.regulaUsus t = .necessitasPraesentisVitae) ∧
    M.conservatVitamIndividuiEtSpeciei .necessitasPraesentisVitae ∧
    M.ordoModalis.conveniens (M.conservatVitamIndividuiEtSpeciei .necessitasPraesentisVitae) ∧
    M.ordoModalis.possibile (M.conservatVitamIndividuiEtSpeciei .necessitasPraesentisVitae) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.conservatVitamIndividuiEtSpeciei .necessitasPraesentisVitae) ∧
    M.disputatioEdge .q141_a6 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q141_a6 2 1 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, ⟨_, hIP1412, _⟩, h141, _⟩
  have hBr := bridge_ip_1412_regula_et_bonum_commune M.ip hIP1412
  rcases h141.2.2.2.1 with ⟨hReg, hCons, _, hConv, hNNec⟩
  exact ⟨hReg, hCons, hConv, hBr.1 M.ordoModalis _ hConv, hNNec,
    hEdge .q141_a6 2 2, hEdge .q141_a6 2 1⟩

/--
@provenance st_id="II-II.q141.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusCardinalis", "Temperantia", "Prudentia", "Iustitia", "Fortitudo"]
@english_summary "Temperance is a cardinal virtue alongside prudence, justice, and fortitude."
-/
theorem thm_II_II_q141_a7 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.estCardinalis .prudentia = true ∧
    M.estCardinalis .iustitia = true ∧
    M.estCardinalis .fortitudo = true ∧
    M.estCardinalis .temperantia = true ∧
    M.disputatioEdge .q141_a7 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q141_a7 3 2 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, _, h141, _⟩
  have hC := h141.2.2.2.2.1
  exact ⟨hC .prudentia, hC .iustitia, hC .fortitudo, hC .temperantia,
    hEdge .q141_a7 1 1, hEdge .q141_a7 3 2⟩

/--
@provenance st_id="II-II.q141.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "BonumCommune", "Iustitia", "Prudentia", "Fortitudo", "Simpliciter", "SecundumQuid"]
@english_summary "Because justice and the higher cardinal virtues look to bonumCommune while temperance directly moderates bonumPrivatum, temperance is minimaInterCardinales and lacks simpliciter pre-eminence, yet excels secundumQuid quoadRefrenationemVehementium (RES_3 -> OBJ_3)."
-/
theorem thm_II_II_q141_a8 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.adBonumCommune .iustitia ∧
    ¬ M.adBonumCommune .temperantia ∧
    M.adBonumPrivatum .temperantia ∧
    M.minimaInterCardinales .temperantia ∧
    M.superatSimpliciter .iustitia .temperantia ∧
    M.superatSimpliciter .prudentia .temperantia ∧
    M.superatSimpliciter .fortitudo .temperantia ∧
    ¬ M.praecellentiaVirtutis.simpliciter .temperantia ∧
    M.praecellentiaVirtutis.secundumQuid .quoadRefrenationemVehementium .temperantia ∧
    M.disputatioEdge .q141_a8 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q141_a8 3 1 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, ⟨hIP1411, _⟩, h141, _⟩
  have hBr := bridge_ip_1411_moderatio_et_tactus M.ip hIP1411
  rcases h141.2.2.2.2 with ⟨_, hBCI, _, _, hNBCT, hBPT, hMin, hSup, hNSimp, hSec⟩
  have hDist := hBr.2 M.praecellentiaVirtutis .temperantia .quoadRefrenationemVehementium hNSimp hSec
  exact ⟨hBCI, hNBCT, hBPT, hMin,
    (hSup .iustitia (by decide)).2, (hSup .prudentia (by decide)).2, (hSup .fortitudo (by decide)).2,
    hDist.1, hDist.2, hEdge .q141_a8 3 3, hEdge .q141_a8 3 1⟩

/--
@provenance st_id="II-II.q142.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Insensibilitas", "Vitium", "Natura", "Delectatio", "Esse"]
@english_summary "Insensibility is a culpable vice contrary to the natural order preserving life."
-/
theorem thm_II_II_q142_a1 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.estVitiumCulpae M.insensibilitas ∧
    M.habetNotamVitii M.insensibilitas .contraOrdinemNaturaeConservativae ∧
    M.disputatioEdge .q142_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q142_a1 1 2 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, _, _, h142, _⟩
  exact ⟨h142.1.1, h142.1.2, hEdge .q142_a1 1 1, hEdge .q142_a1 1 2⟩

/--
@provenance st_id="II-II.q142.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intemperantia", "VitiumPuerile", "Vitium", "Ratio", "SecundumQuid"]
@english_summary "Intemperance is called a childish vice both by likeness to undisciplined childish desire and because unchecked concupiscence grows stronger (RES_2 -> OBJ_2 distinguished secundum quid)."
-/
theorem thm_II_II_q142_a2 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.estVitiumCulpae M.intemperantia ∧
    M.habetNotamVitii M.intemperantia .similitudoPuerilisIndisciplinata ∧
    M.habetNotamVitii M.intemperantia .augmentumSineRefrenatione ∧
    M.disputatioEdge .q142_a2 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q142_a2 2 1 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, _, _, h142, _⟩
  rcases h142.2.1 with ⟨hV, hSim, hAug⟩
  exact ⟨hV, hSim, hAug, hEdge .q142_a2 2 2, hEdge .q142_a2 2 1⟩

/--
@provenance st_id="II-II.q142.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timiditas", "Intemperantia", "Voluntarium", "Vitium", "Simpliciter", "SecundumQuid"]
@english_summary "Along the dedicated RespectusComparationisVitii axis, cowardice is graver exParteMateriae (fugaPericuliMaximi), while intemperance is graver exParteVoluntarii and magisVoluntarium than cowardice (though both remain voluntary)."
-/
theorem thm_II_II_q142_a3 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.estVoluntarium M.timiditas ∧
    M.estVoluntarium M.intemperantia ∧
    M.fugaPericuliMaximi M.timiditas ∧
    M.graviusVitium.secundumQuid .exParteMateriae M.timiditas ∧
    ¬ M.graviusVitium.secundumQuid .exParteMateriae M.intemperantia ∧
    M.graviusVitium.secundumQuid .exParteVoluntarii M.intemperantia ∧
    ¬ M.graviusVitium.secundumQuid .exParteVoluntarii M.timiditas ∧
    M.magisVoluntarium M.intemperantia M.timiditas ∧
    M.disputatioEdge .q142_a3 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q142_a3 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q142_a3 1 2 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, _, _, h142, _⟩
  rcases h142.2.2.1 with ⟨_, hVT, hVI, hFuga, _, hGM_T, hNGM_I, hGV_I, hNGV_T, hMag, _⟩
  exact ⟨hVT, hVI, hFuga, hGM_T, hNGM_I, hGV_I, hNGV_T, hMag,
    hEdge .q142_a3 1 1, hEdge .q142_a3 3 3, hEdge .q142_a3 1 2⟩

/--
@provenance st_id="II-II.q142.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intemperantia", "Opprobrium", "Vitium", "Ratio", "Natura"]
@english_summary "Intemperance is the most disgraceful of vices because it assimilates man to brute animals and obscures the light of reason."
-/
theorem thm_II_II_q142_a4 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.habetNotamVitii M.intemperantia .obscuratioLuminisRationis ∧
    M.habetNotamVitii M.intemperantia .assimilatioBrutisMaximeOpprobriosa ∧
    M.disputatioEdge .q142_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q142_a4 3 1 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, _, _, h142, _⟩
  exact ⟨h142.2.2.2.1, h142.2.2.2.2, hEdge .q142_a4 1 1, hEdge .q142_a4 3 1⟩

/--
@provenance st_id="II-II.q143.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PartesTemperantiae", "PartesIntegrales", "PartesSubiectivae", "PartesPotentiales", "Verecundia", "Honestas"]
@english_summary "Total classification of all 11 enumerated parts of temperance (ParsTemperantiae) into integral (verecundia, honestas), subjective (abstinentia, sobrietas, castitas, pudicitia), and potential (continentia, humilitas, mansuetudo, clementia, modestia) parts, with 4-OBJ / 0-SC / 4-RES Disputatio."
-/
theorem thm_II_II_q143_a1 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    (M.genusPartis .verecundia = .integralis ∧ M.genusPartis .honestas = .integralis) ∧
    (M.genusPartis .abstinentia = .subiectiva ∧ M.genusPartis .sobrietas = .subiectiva ∧
     M.genusPartis .castitas = .subiectiva ∧ M.genusPartis .pudicitia = .subiectiva) ∧
    (M.genusPartis .continentia = .potentialis ∧ M.genusPartis .humilitas = .potentialis ∧
     M.genusPartis .mansuetudo = .potentialis ∧ M.genusPartis .clementia = .potentialis ∧
     M.genusPartis .modestia = .potentialis) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.numObjections .q143_a1 = 4 ∧
    M.numSedContra .q143_a1 = 0 ∧
    M.disputatioEdge .q143_a1 4 4 = some .refutedPremise ∧
    M.disputatioEdge .q143_a1 5 5 = none := by
  rcases hB with ⟨⟨hNObj, hNSC, hEdge, _⟩, ⟨_, _, hIP1421, _⟩, _, _, h143, _⟩
  have hBr := bridge_ip_1413_ordo_delectationis_et_partes M.ip hIP1421
  exact ⟨⟨h143 .verecundia, h143 .honestas⟩,
    ⟨h143 .abstinentia, h143 .sobrietas, h143 .castitas, h143 .pudicitia⟩,
    ⟨h143 .continentia, h143 .humilitas, h143 .mansuetudo, h143 .clementia, h143 .modestia⟩,
    hBr.1, hNObj .q143_a1, hNSC .q143_a1, hEdge .q143_a1 4 4, hEdge .q143_a1 5 5⟩

/--
@provenance st_id="II-II.q144.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Virtus", "Passio", "Simpliciter", "SecundumQuid"]
@english_summary "Shamefacedness (verecundia) is a praiseworthy passion rather than a virtue simpliciter (¬ estVirtusQual.simpliciter), counted as virtue only broadly secundum quid (5 OBJ, 1 SC, 5 RES)."
-/
theorem thm_II_II_q144_a1 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.estPassioLaudabilis M.verecundia ∧
    ¬ M.estVirtusQual.simpliciter M.verecundia ∧
    M.estVirtusQual.secundumQuid .utPassioLaudabilisLarge M.verecundia ∧
    M.numObjections .q144_a1 = 5 ∧
    M.disputatioEdge .q144_a1 5 5 = some .refutedPremise ∧
    M.disputatioEdge .q144_a1 6 6 = none := by
  rcases hB with ⟨⟨hNObj, _, hEdge, _⟩, ⟨hIP1411, _⟩, _, _, _, h144, _⟩
  have hBr := bridge_ip_1411_moderatio_et_tactus M.ip hIP1411
  rcases h144.1 with ⟨hPas, hNSimp, hSec⟩
  have hDist := hBr.2 M.estVirtusQual M.verecundia .utPassioLaudabilisLarge hNSimp hSec
  exact ⟨hPas, hDist.1, hDist.2, hNObj .q144_a1, hEdge .q144_a1 5 5, hEdge .q144_a1 6 6⟩

/--
@provenance st_id="II-II.q144.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Turpitudo", "Voluntarium", "ActusHumanus", "ActusHominis"]
@english_summary "Shamefacedness properly regards disgraceful voluntary acts (actusHumanus, distinct from actusHominis; 4 OBJ, 1 SC, 4 RES, RES_3 distinguished secundum quid)."
-/
theorem thm_II_II_q144_a2 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.obiectumVerecundiaeGenus M.verecundia = .actusHumanus ∧
    M.obiectumVerecundiaeGenus M.verecundia ≠ .actusHominis ∧
    M.numObjections .q144_a2 = 4 ∧
    M.disputatioEdge .q144_a2 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q144_a2 5 5 = none := by
  rcases hB with ⟨⟨hNObj, _, hEdge, _⟩, ⟨_, _, hIP1421, _⟩, _, _, _, h144, _⟩
  have hBr := bridge_ip_1413_ordo_delectationis_et_partes M.ip hIP1421
  have hGen := h144.2.1
  refine ⟨hGen, ?_, hNObj .q144_a2, hEdge .q144_a2 3 3, hEdge .q144_a2 5 5⟩
  rw [hGen]; exact hBr.1

/--
@provenance st_id="II-II.q144.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Honor", "Opprobrium", "Propinqui"]
@english_summary "Man is more ashamed before those closely connected with him or wise witnesses whose judgment carries weight (4 OBJ, 1 SC, 4 RES)."
-/
theorem thm_II_II_q144_a3 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.magisVerecundaturCoram .coniunctiEtSapientes = true ∧
    M.magisVerecundaturCoram .ignotiAutNulliusAuctoritatis = false ∧
    M.numObjections .q144_a3 = 4 ∧
    M.disputatioEdge .q144_a3 4 4 = some .refutedPremise ∧
    M.disputatioEdge .q144_a3 1 4 = none := by
  rcases hB with ⟨⟨hNObj, _, hEdge, _⟩, _, _, _, _, h144, _⟩
  exact ⟨h144.2.2.1.1, h144.2.2.1.2, hNObj .q144_a3, hEdge .q144_a3 4 4, hEdge .q144_a3 1 4⟩

/--
@provenance st_id="II-II.q144.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Virtus", "NecessariumExSuppositione", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "A virtuous person lacks disgraceful acts (¬ habetActumTurpem) and lacks shame simpliciter, yet is disposed secundumQuid exSuppositioneTurpis under ordoModalis.necessariumExSuppositione (not necessariumAbsolute) to recoil from disgrace if supposed (4 OBJ, 1 SC, 4 RES)."
-/
theorem thm_II_II_q144_a4 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    (∃ v, M.estVirVirtuosus v) ∧
    (∀ v, M.estVirVirtuosus v →
      ¬ M.habetActumTurpem v ∧
      ¬ M.potestVerecundari.simpliciter v ∧
      M.potestVerecundari.secundumQuid .exSuppositioneTurpis v ∧
      M.ordoModalis.necessariumExSuppositione (M.recederetATurpitudineSiAccideret v) ∧
      M.ordoModalis.possibile (M.recederetATurpitudineSiAccideret v) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.recederetATurpitudineSiAccideret v)) ∧
    M.numObjections .q144_a4 = 4 ∧
    M.disputatioEdge .q144_a4 4 4 = some .refutedPremise ∧
    M.disputatioEdge .q144_a4 2 4 = none := by
  rcases hB with ⟨⟨hNObj, _, hEdge, _⟩, ⟨_, _, _, hIP1441, _⟩, _, _, _, h144, _⟩
  have hBr := bridge_ip_1414_verecundia_et_suppositio M.ip hIP1441
  rcases h144.2.2.2 with ⟨hEx, hUniv⟩
  refine ⟨hEx, ?_, hNObj .q144_a4, hEdge .q144_a4 4 4, hEdge .q144_a4 2 4⟩
  intro v hv
  rcases hUniv v hv with ⟨hNTurp, hNSimp, hSec, hSupp, hNAbs⟩
  exact ⟨hNTurp, hNSimp, hSec, hSupp, hBr.1 M.ordoModalis _ hSupp, hNAbs⟩

/--
@provenance st_id="II-II.q145.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestas", "Virtus", "Honor", "IdemRe", "DifferensRatione"]
@english_summary "Honesty denotes a state of honorability and is really identical with virtue (idemRe) while differing conceptually (differensRatione) (4 OBJ, 1 SC, 4 RES)."
-/
theorem thm_II_II_q145_a1 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.estStatusHonorabilis M.honestas ∧
    (∀ t, M.estTemperantia t →
      M.distinctioHonestasVirtus.idemRe M.honestas t ∧
      M.distinctioHonestasVirtus.differensRatione M.honestas t) ∧
    M.numObjections .q145_a1 = 4 ∧
    M.disputatioEdge .q145_a1 4 4 = some .refutedPremise ∧
    M.disputatioEdge .q145_a1 5 5 = none := by
  rcases hB with ⟨⟨hNObj, _, hEdge, _⟩, _, _, _, _, _, h145⟩
  exact ⟨h145.1.1, h145.1.2, hNObj .q145_a1, hEdge .q145_a1 4 4, hEdge .q145_a1 5 5⟩

/--
@provenance st_id="II-II.q145.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestas", "DecorSpiritualis", "Ratio", "AnalogiaEntis"]
@english_summary "The honest is identical with spiritual beauty (decor spiritualis), consisting in due proportion and clarity of reason, predicated analogically rather than univocally."
-/
theorem thm_II_II_q145_a2 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.estDecorSpiritualis M.honestas ∧
    M.consistitInProportioneEtClaritate M.honestas ∧
    (M.analogiaHonestatis = .analogiaAttributionis ∨
     M.analogiaHonestatis = .analogiaProportionalitatis) ∧
    M.analogiaHonestatis ≠ .univocum ∧
    M.disputatioEdge .q145_a2 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q145_a2 1 2 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, ⟨_, _, _, _, hIP1451⟩, _, _, _, _, h145⟩
  have hBr := bridge_ip_1415_honestas_et_distinctio_bonorum M.ip hIP1451
  rcases h145.2.1 with ⟨hDec, hProp, hAna⟩
  refine ⟨hDec, hProp, hAna, ?_, hEdge .q145_a2 1 1, hEdge .q145_a2 1 2⟩
  rcases hAna with h | h
  · rw [h]; exact hBr.1
  · rw [h]; exact hBr.2.1

/--
@provenance st_id="II-II.q145.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestum", "Utile", "Delectabile", "IdemRe", "DifferensRatione", "PerSe", "SecundumSe"]
@english_summary "Across RatioBoni (honestum, utile, delectabile), all three are mutually identical in subject (idemRe) yet pairwise conceptually distinct (differensRatione across all 3 pairs), with estPerSeAppetendum, estPropterAliudAppetendum, and estQuietatioAppetitus (RES_3 -> OBJ_3 distinguished secundum quid)."
-/
theorem thm_II_II_q145_a3 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    (∀ a b : RatioBoni, M.distinctioBonorum.idemRe a b) ∧
    M.distinctioBonorum.differensRatione .honestum .utile ∧
    M.distinctioBonorum.differensRatione .honestum .delectabile ∧
    M.distinctioBonorum.differensRatione .utile .delectabile ∧
    M.estPerSeAppetendum .honestum ∧
    M.estPropterAliudAppetendum .utile ∧
    M.estQuietatioAppetitus .delectabile ∧
    M.disputatioEdge .q145_a3 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q145_a3 3 1 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, ⟨_, _, _, _, hIP1451⟩, _, _, _, _, h145⟩
  have hBr := bridge_ip_1415_honestas_et_distinctio_bonorum M.ip hIP1451
  rcases h145.2.2.1 with ⟨hId, hDiff, hPerSe, _, hAliud, _, hQuiet⟩
  have hHU := hBr.2.2 M.distinctioBonorum .honestum .utile (hId .honestum .utile) (hDiff .honestum .utile (by decide))
  have hHD := hBr.2.2 M.distinctioBonorum .honestum .delectabile (hId .honestum .delectabile) (hDiff .honestum .delectabile (by decide))
  have hUD := hBr.2.2 M.distinctioBonorum .utile .delectabile (hId .utile .delectabile) (hDiff .utile .delectabile (by decide))
  exact ⟨hId, hHU.2, hHD.2, hUD.2, hPerSe, hAliud, hQuiet,
    hEdge .q145_a3 3 3, hEdge .q145_a3 3 1⟩

/--
@provenance st_id="II-II.q145.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestas", "Temperantia", "PartesIntegrales", "DecorSpiritualis", "PerSe", "Conveniens"]
@english_summary "Because intemperance is maximally opposed to spiritual beauty, honesty belongs per se (CausalitasModus.perSe) and fittingly (ordoModalis.conveniens) to temperance as an integral part."
-/
theorem thm_II_II_q145_a4 {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) (hB : RespondeoBody M) :
    M.genusPartis .honestas = .integralis ∧
    M.opponiturMaximeDecori M.intemperantia ∧
    M.causaHonestatisAdTemperantiam = .perSe ∧
    M.causaHonestatisAdTemperantiam ≠ .perAccidens ∧
    M.ordoModalis.conveniens (M.genusPartis .honestas = .integralis) ∧
    M.ordoModalis.possibile (M.genusPartis .honestas = .integralis) ∧
    M.disputatioEdge .q145_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q145_a4 2 3 = none := by
  rcases hB with ⟨⟨_, _, hEdge, _⟩, ⟨_, hIP1412, hIP1421, _⟩, _, _, h143, _, h145⟩
  have hBr12 := bridge_ip_1412_regula_et_bonum_commune M.ip hIP1412
  have hBr21 := bridge_ip_1413_ordo_delectationis_et_partes M.ip hIP1421
  rcases h145.2.2.2 with ⟨hOpp, hCausa, hConv⟩
  refine ⟨h143 .honestas, hOpp, hCausa, ?_, hConv, hBr12.1 M.ordoModalis _ hConv,
    hEdge .q145_a4 1 1, hEdge .q145_a4 2 3⟩
  rw [hCausa]; exact hBr21.2

end FormalSumma.Adjudicated.II_II_Q141_Q145_DeTemperantia
