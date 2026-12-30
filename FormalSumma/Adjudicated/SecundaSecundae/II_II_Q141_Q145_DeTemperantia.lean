import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.II_II_Q141_Q145_DeTemperantia

/-!
@provenance st_id="II-II.q141.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Vitium", "Insensibilitas", "Intemperantia", "Timiditas", "Verecundia", "Honestas", "DecorSpiritualis", "Tactus", "Gustus", "MediumRationis", "NecessitasPraesentisVitae", "BonumCommune", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "PerSe", "Voluntarium", "Conveniens"]
@english_summary "Adjudicated formalization reconciling BlindA and BlindB specifications for ST II-II, qq. 141-145 (De Temperantia, opposing vices, parts, verecundia, honestas; 21 articles), with explicit non-bijective Disputatio encoding for II-II.q141.a1 and isolated ImplicitPremises binding."
-/

namespace FormalSumma.Adjudicated.II_II_Q141_Q145_DeTemperantia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q141_Q145_DeTemperantia

/-! ### Disputatio Representation (`II-II.q141.a1`, non-bijective: 3 OBJ, 1 SC, 3 RES) -/

/-- Classification of Disputatio reply edges used in `II-II.q141.a1`. -/
inductive GenusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Objections of `II-II.q141.a1` (*Utrum temperantia sit virtus*). -/
inductive Obj_q141_a1 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Replies (*ad*) of `II-II.q141.a1` (`3 RES` mapped many-to-many to `3 OBJ`). -/
inductive Res_q141_a1 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Canonical non-bijective Disputatio graph of `II-II.q141.a1`:
`RES_1 -> OBJ_1`, `RES_2 -> OBJ_1, OBJ_2, OBJ_3`, `RES_3 -> OBJ_3`. -/
def disputatio_q141_a1_maps (r : Res_q141_a1) (o : Obj_q141_a1) : Prop :=
  (r = .res1 ∧ o = .obj1) ∨
  (r = .res2 ∧ (o = .obj1 ∨ o = .obj2 ∨ o = .obj3)) ∨
  (r = .res3 ∧ o = .obj3)

/-- Status annotation on each active edge of `II-II.q141.a1` (all `REFUTED_PREMISE`). -/
def disputatio_q141_a1_status (r : Res_q141_a1) (o : Obj_q141_a1) : Option GenusResponsionis :=
  match r, o with
  | .res1, .obj1 => some .refutedPremise
  | .res2, .obj1 => some .refutedPremise
  | .res2, .obj2 => some .refutedPremise
  | .res2, .obj3 => some .refutedPremise
  | .res3, .obj3 => some .refutedPremise
  | _, _ => none

/-! ### Domain Taxonomies Reconciling BlindA & BlindB -/

/-- Exterior senses evaluated when delimiting temperance's proper matter (`II-II.q141.aa.4-5`). -/
inductive SensusExterior where
  | tactus
  | gustusQuaTactus
  | gustusQuaDiscretorSaporum
  | olfactus
  | visus
  | auditus
  deriving DecidableEq, Repr

/-- Cardinal virtues compared for relative excellence (`II-II.q141.aa.7-8`). -/
inductive VirtusCardinalis where
  | prudentia
  | iustitia
  | fortitudo
  | temperantia
  deriving DecidableEq, Repr

/-- Threefold taxonomy of parts of a cardinal virtue (`II-II.q143.a1`). -/
inductive GenusPartisVirtutis where
  | integralis
  | subiectiva
  | potentialis
  deriving DecidableEq, Repr

/-- Named parts of temperance enumerated in `II-II.q143.a1` (and qq. 144-145). -/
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

/-- Threefold division of the good (`II-II.q145.a3`). -/
inductive RatioBoni where
  | honestum
  | utile
  | delectabile
  deriving DecidableEq, Repr

/-- Canonical partition map assigning each named part of temperance to its genus. -/
def canonicaGenusPartis (p : ParsTemperantiae) : GenusPartisVirtutis :=
  match p with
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

/-! ### Open Adjudicated State Record -/

/-- Open, mutable-friendly state record for `ST II-II, qq. 141-145` (`De Temperantia`).
Individual `Prop` and Kernel fields can be instantiated over `Ω₀` or flipped one-by-one
to construct counterfeit-satisfiable mutants. -/
structure II_II_Q141_Q145_DeTemperantiaState where
  /-- Isolated unstated Scholastic/Aristotelian/Patristic bridge premises (`IP-1411..IP-1451`). -/
  ip : ImplicitPremisesII_II_Q141_Q145_DeTemperantia
  /-- Three-tier Thomistic modality preventing collapse of `conveniens` and `ex suppositione` into absolute necessity. -/
  ordoModalis : OrdoModalis

  -- Explicit non-bijective Disputatio relation for II-II.q141.a1
  disputatioQ141A1 : Res_q141_a1 → Obj_q141_a1 → Prop
  disputatioQ141A1Status : Res_q141_a1 → Obj_q141_a1 → Option GenusResponsionis

  -- Q141: De temperantia (aa. 1-8)
  temperantiaEstVirtus : Prop
  temperantiaModeratMotusContraRationem : Prop
  temperantiaInclinatAdBonumRationis : Prop
  mediumTemperantiae : MediumVirtutis
  temperantiaGeneralisSecundumQuid : Prop
  temperantiaEstVirtusSpecialisSimpliciter : Prop
  temperantiaCircaConcupiscentias : Prop
  temperantiaCircaDelectationes : Prop
  temperantiaCircaTristitiasIndirecte : Prop
  sensusPrimariusTemperantiae : SensusExterior → Prop
  sensusParticipatSecundario : SensusExterior → Prop
  tactusNecessariusAdConservationemVitae : Prop
  gustusUtTactusEstMateriaTemperantiae : Prop
  gustusUtSaporNonEstMateriaTemperantiae : Prop
  regulaEstNecessitasPraesentisVitae : Prop
  conservatIndividuumEtSpeciem : Prop
  temperantiaEstVirtusCardinalis : Prop
  cardinalis : VirtusCardinalis → Prop
  ordinatInDifficillimis : Prop
  modusRedundatInAlias : Prop
  temperantiaNonPotissimaSimpliciter : Prop
  prudentiaIustitiaFortitudoSuperantTemperantiam : Prop
  temperantiaExcellitSecundumQuidRefrenatio : Prop
  bonumCommuneSuperatPrivatum : Prop

  -- Q142: De vitiis oppositis temperantiae (aa. 1-4)
  insensibilitasEstVitium : Prop
  insensibilitasContraOrdinemNaturae : Prop
  naturaDelectationemOrdinaAdNecessaria : Prop
  intemperantiaEstVitiumPuerile : Prop
  intemperantiaSimilisPueriDesiderio : Prop
  intemperantiaCrescitSineRefrenatione : Prop
  timiditasGraviorExParteMateriae : Prop
  intemperantiaGraviorExParteVoluntarii : Prop
  intemperantiaMagisVoluntariaQuamTimiditas : Prop
  intemperantiaMaximeOpprobriosum : Prop
  intemperantiaObscuratLumenRationis : Prop
  intemperantiaAssimilaBrutis : Prop

  -- Q143: De partibus temperantiae (a. 1; 4 OBJ, 0 SC, 4 RES)
  partesIntegralesRecte : Prop
  partesSubiectivaeRecte : Prop
  partesPotentialesRecte : Prop
  genusPartis : ParsTemperantiae → GenusPartisVirtutis

  -- Q144: De verecundia (aa. 1-4)
  verecundiaEstPassioLaudabilis : Prop
  verecundiaNonEstVirtusSimpliciter : Prop
  verecundiaEstVirtusLargeSecundumQuid : Prop
  verecundiaCircaActumTurpemVoluntarium : Prop
  verecundiaGenusActus : GenusActus
  verecundiaMagisCoramPropinquis : Prop
  virtuosusNonVerecundaturSimpliciter : Prop
  virtuosusVerecundaturExSuppositione : Prop

  -- Q145: De honestate (aa. 1-4)
  honestasEstStatusHonorabilis : Prop
  honestasIdemReCumVirtute : Prop
  honestasDifferensRationeAVirtute : Prop
  honestasEstDecorSpiritualis : Prop
  honestasConsistitInProportioneEtClaritate : Prop
  analogiaHonestatis : AnalogiaEntis
  distinctioBonorum : DistinctioReEtRatione RatioBoni
  honestumAppetiturPerSe : Prop
  utileAppetiturPropterAliud : Prop
  delectabileEstQuietatioAppetitus : Prop
  honestasParsIntegralisTemperantiae : Prop
  intemperantiaOpponiturMaximeDecori : Prop
  causaHonestatisAdTemperantiam : CausalitasModus

/-! ### Modular Doctrinal Sub-Clauses & Restrictive `RespondeoBody` -/

/-- Exact non-bijective Disputatio soundness for `II-II.q141.a1` (`3 OBJ, 1 SC, 3 RES`). -/
def DisputatioQ141A1Sound (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  (∀ r o, M.disputatioQ141A1 r o ↔ disputatio_q141_a1_maps r o) ∧
  (∀ r o, M.disputatioQ141A1 r o → M.disputatioQ141A1Status r o = some .refutedPremise) ∧
  (∃ r o1 o2, o1 ≠ o2 ∧ M.disputatioQ141A1 r o1 ∧ M.disputatioQ141A1 r o2) ∧
  (∃ o r1 r2, r1 ≠ r2 ∧ M.disputatioQ141A1 r1 o ∧ M.disputatioQ141A1 r2 o)

/-- Bundle of all five unstated bridge premises required across `ST II-II, qq. 141-145`. -/
def ImplicitPremisesSound (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  M.ip.ip_1411_moderatio_rationis_et_primatus_tactus ∧
  M.ip.ip_1412_regula_necessitatis_et_bonum_commune ∧
  M.ip.ip_1421_ordo_delectationis_voluntarium_et_partes ∧
  M.ip.ip_1441_verecundia_passio_et_suppositio_virtuosi ∧
  M.ip.ip_1451_honestas_decor_et_distinctio_bonorum

/-- Core doctrinal conjunction for `ST II-II, q. 141` (aa. 1-8). -/
def Q141Doctrina (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  (M.temperantiaEstVirtus ∧
   M.temperantiaModeratMotusContraRationem ∧
   M.temperantiaInclinatAdBonumRationis ∧
   M.mediumTemperantiae = .mediumRationis) ∧
  (M.temperantiaGeneralisSecundumQuid ∧
   M.temperantiaEstVirtusSpecialisSimpliciter) ∧
  (M.temperantiaCircaConcupiscentias ∧
   M.temperantiaCircaDelectationes ∧
   M.temperantiaCircaTristitiasIndirecte) ∧
  (M.sensusPrimariusTemperantiae .tactus ∧
   M.tactusNecessariusAdConservationemVitae ∧
   ¬ M.sensusPrimariusTemperantiae .visus ∧
   ¬ M.sensusPrimariusTemperantiae .auditus ∧
   ¬ M.sensusPrimariusTemperantiae .olfactus ∧
   (M.sensusParticipatSecundario .visus ∨
    M.sensusParticipatSecundario .auditus ∨
    M.sensusParticipatSecundario .olfactus)) ∧
  (M.sensusPrimariusTemperantiae .gustusQuaTactus ∧
   M.gustusUtTactusEstMateriaTemperantiae ∧
   ¬ M.sensusPrimariusTemperantiae .gustusQuaDiscretorSaporum ∧
   M.gustusUtSaporNonEstMateriaTemperantiae) ∧
  (M.regulaEstNecessitasPraesentisVitae ∧
   M.conservatIndividuumEtSpeciem ∧
   M.ordoModalis.conveniens M.regulaEstNecessitasPraesentisVitae ∧
   ¬ M.ordoModalis.necessariumAbsolute M.regulaEstNecessitasPraesentisVitae) ∧
  (M.temperantiaEstVirtusCardinalis ∧
   M.cardinalis .prudentia ∧
   M.cardinalis .iustitia ∧
   M.cardinalis .fortitudo ∧
   M.cardinalis .temperantia ∧
   M.ordinatInDifficillimis ∧
   M.modusRedundatInAlias) ∧
  (M.temperantiaNonPotissimaSimpliciter ∧
   M.prudentiaIustitiaFortitudoSuperantTemperantiam ∧
   M.bonumCommuneSuperatPrivatum ∧
   M.temperantiaExcellitSecundumQuidRefrenatio)

/-- Core doctrinal conjunction for `ST II-II, q. 142` (aa. 1-4). -/
def Q142Doctrina (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  (M.insensibilitasEstVitium ∧
   M.insensibilitasContraOrdinemNaturae ∧
   M.naturaDelectationemOrdinaAdNecessaria) ∧
  (M.intemperantiaEstVitiumPuerile ∧
   M.intemperantiaSimilisPueriDesiderio ∧
   M.intemperantiaCrescitSineRefrenatione) ∧
  (M.timiditasGraviorExParteMateriae ∧
   M.intemperantiaGraviorExParteVoluntarii ∧
   M.intemperantiaMagisVoluntariaQuamTimiditas) ∧
  (M.intemperantiaMaximeOpprobriosum ∧
   M.intemperantiaObscuratLumenRationis ∧
   M.intemperantiaAssimilaBrutis)

/-- Core doctrinal conjunction for `ST II-II, q. 143` (a. 1). -/
def Q143Doctrina (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  M.partesIntegralesRecte ∧
  M.partesSubiectivaeRecte ∧
  M.partesPotentialesRecte ∧
  (∀ p, M.genusPartis p = canonicaGenusPartis p)

/-- Core doctrinal conjunction for `ST II-II, q. 144` (aa. 1-4). -/
def Q144Doctrina (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  (M.verecundiaEstPassioLaudabilis ∧
   M.verecundiaNonEstVirtusSimpliciter ∧
   M.verecundiaEstVirtusLargeSecundumQuid) ∧
  (M.verecundiaCircaActumTurpemVoluntarium ∧
   M.verecundiaGenusActus = .actusHumanus) ∧
  M.verecundiaMagisCoramPropinquis ∧
  (M.virtuosusNonVerecundaturSimpliciter ∧
   M.virtuosusVerecundaturExSuppositione ∧
   M.ordoModalis.necessariumExSuppositione M.virtuosusVerecundaturExSuppositione ∧
   ¬ M.ordoModalis.necessariumAbsolute M.virtuosusVerecundaturExSuppositione)

/-- Core doctrinal conjunction for `ST II-II, q. 145` (aa. 1-4). -/
def Q145Doctrina (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  (M.honestasEstStatusHonorabilis ∧
   M.honestasIdemReCumVirtute ∧
   M.honestasDifferensRationeAVirtute) ∧
  (M.honestasEstDecorSpiritualis ∧
   M.honestasConsistitInProportioneEtClaritate ∧
   (M.analogiaHonestatis = .analogiaAttributionis ∨
    M.analogiaHonestatis = .analogiaProportionalitatis)) ∧
  (M.distinctioBonorum.idemRe .honestum .utile ∧
   M.distinctioBonorum.idemRe .honestum .delectabile ∧
   M.distinctioBonorum.differensRatione .honestum .utile ∧
   M.distinctioBonorum.differensRatione .honestum .delectabile ∧
   M.distinctioBonorum.differensRatione .utile .delectabile ∧
   M.honestumAppetiturPerSe ∧
   M.utileAppetiturPropterAliud ∧
   M.delectabileEstQuietatioAppetitus) ∧
  (M.honestasParsIntegralisTemperantiae ∧
   M.intemperantiaOpponiturMaximeDecori ∧
   M.causaHonestatisAdTemperantiam = .perSe ∧
   M.ordoModalis.conveniens M.honestasParsIntegralisTemperantiae)

/-- Restrictive `RespondeoBody` conjoining all doctrinal propositions across qq. 141-145,
non-bijective Disputatio soundness for `II-II.q141.a1`, and all five isolated `ip` premises. -/
def RespondeoBody (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  DisputatioQ141A1Sound M ∧
  ImplicitPremisesSound M ∧
  Q141Doctrina M ∧
  Q142Doctrina M ∧
  Q143Doctrina M ∧
  Q144Doctrina M ∧
  Q145Doctrina M

/-! ### Helper Lemma for the Non-Bijective Disputatio Graph -/

/-- Structural witness that `disputatio_q141_a1_maps` is strictly many-to-many (non-bijective). -/
theorem disputatio_q141_a1_strictly_nonbijective :
    (∃ r o1 o2, o1 ≠ o2 ∧ disputatio_q141_a1_maps r o1 ∧ disputatio_q141_a1_maps r o2) ∧
    (∃ o r1 r2, r1 ≠ r2 ∧ disputatio_q141_a1_maps r1 o ∧ disputatio_q141_a1_maps r2 o) := by
  refine ⟨⟨.res2, .obj1, .obj2, by decide, ?_, ?_⟩,
          ⟨.obj1, .res1, .res2, by decide, ?_, ?_⟩⟩
  · exact Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩)
  · exact Or.inr (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩)
  · exact Or.inl ⟨rfl, rfl⟩
  · exact Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩)

/-! ### Twenty-One Adjudicated Article Theorems (`II-II.q141.a1` .. `II-II.q145.a4`) -/

/--
@provenance st_id="II-II.q141.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Ratio", "Motus", "MediumRationis", "MediumRei", "RefutatioPraemissae"]
@english_summary "Temperance is a virtue because it restrains sensible motions contrary to reason and inclines man to the good of reason according to a rational mean (distinct from justice's mediumRei). Explicitly encodes the non-bijective Disputatio mapping of II-II.q141.a1 (RES_1->OBJ_1, RES_2->OBJ_1/2/3, RES_3->OBJ_3, all REFUTED_PREMISE) and links IP-1411."
-/
theorem thm_II_II_q141_a1 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.temperantiaEstVirtus ∧
    M.temperantiaModeratMotusContraRationem ∧
    M.temperantiaInclinatAdBonumRationis ∧
    M.mediumTemperantiae = .mediumRationis ∧
    M.mediumTemperantiae ≠ .mediumRei ∧
    (M.disputatioQ141A1 .res1 .obj1 ∧
     M.disputatioQ141A1 .res2 .obj1 ∧
     M.disputatioQ141A1 .res2 .obj2 ∧
     M.disputatioQ141A1 .res2 .obj3 ∧
     M.disputatioQ141A1 .res3 .obj3 ∧
     ¬ M.disputatioQ141A1 .res1 .obj2 ∧
     ¬ M.disputatioQ141A1 .res1 .obj3 ∧
     ¬ M.disputatioQ141A1 .res3 .obj1 ∧
     ¬ M.disputatioQ141A1 .res3 .obj2) ∧
    (∀ r o, M.disputatioQ141A1 r o → M.disputatioQ141A1Status r o = some .refutedPremise) ∧
    (∃ r o1 o2, o1 ≠ o2 ∧ M.disputatioQ141A1 r o1 ∧ M.disputatioQ141A1 r o2) ∧
    (∃ o r1 r2, r1 ≠ r2 ∧ M.disputatioQ141A1 r1 o ∧ M.disputatioQ141A1 r2 o) ∧
    M.ip.ip_1411_moderatio_rationis_et_primatus_tactus := by
  rcases hB with ⟨⟨hMap, hStat, hOneMany, hManyOne⟩, ⟨hIP1411, _⟩, ⟨⟨hV, hMod, hInc, hMed⟩, _⟩, _⟩
  refine ⟨hV, hMod, hInc, hMed, ?_, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, hStat, hOneMany, hManyOne, hIP1411⟩
  · rw [hMed]; decide
  · exact (hMap .res1 .obj1).2 (Or.inl ⟨rfl, rfl⟩)
  · exact (hMap .res2 .obj1).2 (Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩))
  · exact (hMap .res2 .obj2).2 (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩))
  · exact (hMap .res2 .obj3).2 (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr rfl)⟩))
  · exact (hMap .res3 .obj3).2 (Or.inr (Or.inr ⟨rfl, rfl⟩))
  · intro h
    rcases (hMap .res1 .obj2).1 h with ⟨_, ho⟩ | ⟨hr, _⟩ | ⟨hr, _⟩
    · exact nomatch ho
    · exact nomatch hr
    · exact nomatch hr
  · intro h
    rcases (hMap .res1 .obj3).1 h with ⟨_, ho⟩ | ⟨hr, _⟩ | ⟨hr, _⟩
    · exact nomatch ho
    · exact nomatch hr
    · exact nomatch hr
  · intro h
    rcases (hMap .res3 .obj1).1 h with ⟨hr, _⟩ | ⟨hr, _⟩ | ⟨_, ho⟩
    · exact nomatch hr
    · exact nomatch hr
    · exact nomatch ho
  · intro h
    rcases (hMap .res3 .obj2).1 h with ⟨hr, _⟩ | ⟨hr, _⟩ | ⟨_, ho⟩
    · exact nomatch hr
    · exact nomatch hr
    · exact nomatch ho

/--
@provenance st_id="II-II.q141.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Simpliciter", "SecundumQuid", "Moderatio"]
@english_summary "Taken broadly as moderation, temperance is a general condition of every virtue secundum quid; restricted to the strongest desires and pleasures, it is a special virtue simpliciter."
-/
theorem thm_II_II_q141_a2 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.temperantiaGeneralisSecundumQuid ∧
    M.temperantiaEstVirtusSpecialisSimpliciter :=
  hB.2.2.1.2.1

/--
@provenance st_id="II-II.q141.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Concupiscentia", "Delectatio", "Tristitia", "Motus"]
@english_summary "Temperance is directly about desires and pleasures, and indirectly/consequently about the sorrows arising from the absence of those pleasures."
-/
theorem thm_II_II_q141_a3 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.temperantiaCircaConcupiscentias ∧
    M.temperantiaCircaDelectationes ∧
    M.temperantiaCircaTristitiasIndirecte :=
  hB.2.2.1.2.2.1

/--
@provenance st_id="II-II.q141.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Delectatio", "Tactus", "Natura", "PerSe"]
@english_summary "Temperance is primarily and per se about pleasures of touch, which accompany operations necessary for life preservation; sight, hearing, and smell are not primary proper matter, though they may participate secondarily in relation to touch."
-/
theorem thm_II_II_q141_a4 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.sensusPrimariusTemperantiae .tactus ∧
    M.tactusNecessariusAdConservationemVitae ∧
    ¬ M.sensusPrimariusTemperantiae .visus ∧
    ¬ M.sensusPrimariusTemperantiae .auditus ∧
    ¬ M.sensusPrimariusTemperantiae .olfactus ∧
    (M.sensusParticipatSecundario .visus ∨
     M.sensusParticipatSecundario .auditus ∨
     M.sensusParticipatSecundario .olfactus) :=
  hB.2.2.1.2.2.2.1

/--
@provenance st_id="II-II.q141.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Gustus", "Tactus", "Delectatio", "SecundumQuid", "SecundumSe"]
@english_summary "Temperance concerns pleasures of taste not insofar as taste discerns flavors, but insofar as taste is a certain kind of touch ordered to nourishment."
-/
theorem thm_II_II_q141_a5 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.sensusPrimariusTemperantiae .gustusQuaTactus ∧
    M.gustusUtTactusEstMateriaTemperantiae ∧
    ¬ M.sensusPrimariusTemperantiae .gustusQuaDiscretorSaporum ∧
    M.gustusUtSaporNonEstMateriaTemperantiae :=
  hB.2.2.1.2.2.2.2.1

/--
@provenance st_id="II-II.q141.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["RegulaTemperantiae", "NecessitasPraesentisVitae", "Conveniens", "Possibile", "Ratio"]
@english_summary "The rule of temperance depends on the fitting necessity of the present life (conveniens, distinct from absolute necessity) to preserve individual and species life; links IP-1412."
-/
theorem thm_II_II_q141_a6 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.regulaEstNecessitasPraesentisVitae ∧
    M.conservatIndividuumEtSpeciem ∧
    M.ordoModalis.conveniens M.regulaEstNecessitasPraesentisVitae ∧
    ¬ M.ordoModalis.necessariumAbsolute M.regulaEstNecessitasPraesentisVitae ∧
    M.ordoModalis.possibile M.regulaEstNecessitasPraesentisVitae ∧
    M.ip.ip_1412_regula_necessitatis_et_bonum_commune := by
  rcases hB.2.2.1.2.2.2.2.2.1 with ⟨hReg, hCons, hConv, hNonAbs⟩
  exact ⟨hReg, hCons, hConv, hNonAbs, M.ordoModalis.conv_impl_poss _ hConv, hB.2.1.2.1⟩

/--
@provenance st_id="II-II.q141.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusCardinalis", "Temperantia", "Prudentia", "Iustitia", "Fortitudo"]
@english_summary "Temperance is a cardinal virtue alongside prudence, justice, and fortitude because it exercises moderation in the most difficult natural impulses and its mode redounds to other virtues."
-/
theorem thm_II_II_q141_a7 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.temperantiaEstVirtusCardinalis ∧
    M.cardinalis .prudentia ∧
    M.cardinalis .iustitia ∧
    M.cardinalis .fortitudo ∧
    M.cardinalis .temperantia ∧
    M.ordinatInDifficillimis ∧
    M.modusRedundatInAlias :=
  hB.2.2.1.2.2.2.2.2.2.1

/--
@provenance st_id="II-II.q141.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "BonumCommune", "Iustitia", "Prudentia", "Fortitudo", "Simpliciter", "SecundumQuid"]
@english_summary "Temperance is not the greatest virtue simpliciter because the common good surpasses the private good (prudence, justice, and fortitude excel it); yet it excels secundum quid in restraining the most vehement bodily passions."
-/
theorem thm_II_II_q141_a8 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.temperantiaNonPotissimaSimpliciter ∧
    M.prudentiaIustitiaFortitudoSuperantTemperantiam ∧
    M.bonumCommuneSuperatPrivatum ∧
    M.temperantiaExcellitSecundumQuidRefrenatio :=
  hB.2.2.1.2.2.2.2.2.2.2

/--
@provenance st_id="II-II.q142.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Insensibilitas", "Vitium", "Natura", "Delectatio", "Esse"]
@english_summary "Insensibility is a vice by defect because nature attaches pleasure to operations necessary for preserving life, making rejection of such pleasures contrary to natural order."
-/
theorem thm_II_II_q142_a1 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.insensibilitasEstVitium ∧
    M.insensibilitasContraOrdinemNaturae ∧
    M.naturaDelectationemOrdinaAdNecessaria :=
  hB.2.2.2.1.1

/--
@provenance st_id="II-II.q142.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intemperantia", "VitiumPuerile", "Vitium", "Ratio", "SecundumQuid"]
@english_summary "Intemperance is called a childish vice both by likeness to unruly desires lacking rational discipline and because without restraint it grows stronger like an unchecked child."
-/
theorem thm_II_II_q142_a2 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.intemperantiaEstVitiumPuerile ∧
    M.intemperantiaSimilisPueriDesiderio ∧
    M.intemperantiaCrescitSineRefrenatione :=
  hB.2.2.2.1.2.1

/--
@provenance st_id="II-II.q142.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timiditas", "Intemperantia", "Voluntarium", "Vitium", "Simpliciter", "SecundumQuid"]
@english_summary "Twofold comparison axis between cowardice and intemperance: ex parte materiae cowardice is graver (danger of death vs. tactile pleasure), whereas ex parte voluntarii intemperance is graver and more voluntary."
-/
theorem thm_II_II_q142_a3 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.timiditasGraviorExParteMateriae ∧
    M.intemperantiaGraviorExParteVoluntarii ∧
    M.intemperantiaMagisVoluntariaQuamTimiditas :=
  hB.2.2.2.1.2.2.1

/--
@provenance st_id="II-II.q142.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intemperantia", "Opprobrium", "Vitium", "Ratio", "Natura"]
@english_summary "Intemperance is the most disgraceful of sins because it binds man to pleasures shared with brute animals and obscures the light of reason."
-/
theorem thm_II_II_q142_a4 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.intemperantiaMaximeOpprobriosum ∧
    M.intemperantiaObscuratLumenRationis ∧
    M.intemperantiaAssimilaBrutis :=
  hB.2.2.2.1.2.2.2

/--
@provenance st_id="II-II.q143.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PartesTemperantiae", "PartesIntegrales", "PartesSubiectivae", "PartesPotentiales", "Verecundia", "Honestas"]
@english_summary "The parts of temperance are rightly assigned into integral (verecundia, honestas), subjective (abstinentia, sobrietas, castitas, pudicitia), and potential (continentia, humilitas, mansuetudo, clementia, modestia) parts; links IP-1421. (Disputatio note: 4 OBJ, 0 SC, 4 RES.)"
-/
theorem thm_II_II_q143_a1 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.partesIntegralesRecte ∧
    M.partesSubiectivaeRecte ∧
    M.partesPotentialesRecte ∧
    (M.genusPartis .verecundia = .integralis ∧ M.genusPartis .honestas = .integralis) ∧
    (M.genusPartis .abstinentia = .subiectiva ∧ M.genusPartis .sobrietas = .subiectiva ∧
     M.genusPartis .castitas = .subiectiva ∧ M.genusPartis .pudicitia = .subiectiva) ∧
    (M.genusPartis .continentia = .potentialis ∧ M.genusPartis .humilitas = .potentialis ∧
     M.genusPartis .mansuetudo = .potentialis ∧ M.genusPartis .clementia = .potentialis ∧
     M.genusPartis .modestia = .potentialis) ∧
    M.ip.ip_1421_ordo_delectationis_voluntarium_et_partes := by
  rcases hB.2.2.2.2.1 with ⟨hI, hS, hP, hGen⟩
  refine ⟨hI, hS, hP, ⟨hGen .verecundia, hGen .honestas⟩,
    ⟨hGen .abstinentia, hGen .sobrietas, hGen .castitas, hGen .pudicitia⟩,
    ⟨hGen .continentia, hGen .humilitas, hGen .mansuetudo, hGen .clementia, hGen .modestia⟩,
    hB.2.1.2.2.1⟩

/--
@provenance st_id="II-II.q144.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Virtus", "Passio", "Simpliciter", "SecundumQuid"]
@english_summary "Strictly speaking shamefacedness is a praiseworthy passion (fear of disgrace) rather than a perfect habitual virtue simpliciter; broadly speaking it is counted with virtue secundum quid as an integral part of temperance."
-/
theorem thm_II_II_q144_a1 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.verecundiaEstPassioLaudabilis ∧
    M.verecundiaNonEstVirtusSimpliciter ∧
    M.verecundiaEstVirtusLargeSecundumQuid :=
  hB.2.2.2.2.2.1.1

/--
@provenance st_id="II-II.q144.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Turpitudo", "Voluntarium", "ActusHumanus", "ActusHominis"]
@english_summary "Shamefacedness is properly about disgraceful voluntary actions (actusHumanus, distinct from non-deliberate actusHominis) because reproach presupposes voluntary imputability."
-/
theorem thm_II_II_q144_a2 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.verecundiaCircaActumTurpemVoluntarium ∧
    M.verecundiaGenusActus = .actusHumanus ∧
    M.verecundiaGenusActus ≠ .actusHominis := by
  rcases hB.2.2.2.2.2.1.2.1 with ⟨hCirca, hGen⟩
  refine ⟨hCirca, hGen, ?_⟩
  rw [hGen]; decide

/--
@provenance st_id="II-II.q144.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Honor", "Opprobrium", "Propinqui"]
@english_summary "Because reproach opposes honor as an attestation of excellence, man is more ashamed before those more closely connected with him or whose witness carries greater authority."
-/
theorem thm_II_II_q144_a3 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.verecundiaMagisCoramPropinquis :=
  hB.2.2.2.2.2.1.2.2.1

/--
@provenance st_id="II-II.q144.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Virtus", "NecessariumExSuppositione", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "Virtuous men lack actual shame simpliciter, yet retain a conditionally necessary disposition (necessariumExSuppositione, not necessariumAbsolute) to recoil from disgrace were a base act supposed; links IP-1441."
-/
theorem thm_II_II_q144_a4 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.virtuosusNonVerecundaturSimpliciter ∧
    M.virtuosusVerecundaturExSuppositione ∧
    M.ordoModalis.necessariumExSuppositione M.virtuosusVerecundaturExSuppositione ∧
    ¬ M.ordoModalis.necessariumAbsolute M.virtuosusVerecundaturExSuppositione ∧
    M.ordoModalis.possibile M.virtuosusVerecundaturExSuppositione ∧
    M.ip.ip_1441_verecundia_passio_et_suppositio_virtuosi := by
  rcases hB.2.2.2.2.2.1.2.2.2 with ⟨hNonSimp, hSupp, hNecSupp, hNonAbs⟩
  exact ⟨hNonSimp, hSupp, hNecSupp, hNonAbs, M.ordoModalis.supp_impl_poss _ hNecSupp, hB.2.1.2.2.2.1⟩

/--
@provenance st_id="II-II.q145.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestas", "Virtus", "Honor", "IdemRe", "DifferensRatione"]
@english_summary "Honesty denotes a state of honorability and is really identical with virtue (idem re), while differing conceptually (differens ratione) as worthiness of honor."
-/
theorem thm_II_II_q145_a1 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.honestasEstStatusHonorabilis ∧
    M.honestasIdemReCumVirtute ∧
    M.honestasDifferensRationeAVirtute :=
  hB.2.2.2.2.2.2.1

/--
@provenance st_id="II-II.q145.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestas", "DecorSpiritualis", "Ratio", "AnalogiaEntis"]
@english_summary "The honest is identical with spiritual beauty (decor spiritualis), consisting in due proportion and clarity of reason, predicated analogically rather than univocally."
-/
theorem thm_II_II_q145_a2 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.honestasEstDecorSpiritualis ∧
    M.honestasConsistitInProportioneEtClaritate ∧
    (M.analogiaHonestatis = .analogiaAttributionis ∨
     M.analogiaHonestatis = .analogiaProportionalitatis) ∧
    M.analogiaHonestatis ≠ .univocum := by
  rcases hB.2.2.2.2.2.2.2.1 with ⟨hDecor, hProp, hAna⟩
  refine ⟨hDecor, hProp, hAna, ?_⟩
  rcases hAna with h | h <;> rw [h] <;> decide

/--
@provenance st_id="II-II.q145.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestum", "Utile", "Delectabile", "IdemRe", "DifferensRatione", "PerSe", "SecundumSe"]
@english_summary "The honest, the useful, and the pleasant concur in the same subject (idem re) yet differ pairwise conceptually (differens ratione): honestum is desired per se, utile for a further end, and delectabile as repose of appetite; links IP-1451."
-/
theorem thm_II_II_q145_a3 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.distinctioBonorum.idemRe .honestum .utile ∧
    M.distinctioBonorum.idemRe .honestum .delectabile ∧
    M.distinctioBonorum.differensRatione .honestum .utile ∧
    M.distinctioBonorum.differensRatione .honestum .delectabile ∧
    M.distinctioBonorum.differensRatione .utile .delectabile ∧
    M.honestumAppetiturPerSe ∧
    M.utileAppetiturPropterAliud ∧
    M.delectabileEstQuietatioAppetitus ∧
    M.ip.ip_1451_honestas_decor_et_distinctio_bonorum := by
  rcases hB.2.2.2.2.2.2.2.2.1 with ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩
  exact ⟨h1, h2, h3, h4, h5, h6, h7, h8, hB.2.1.2.2.2.2⟩

/--
@provenance st_id="II-II.q145.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestas", "Temperantia", "PartesIntegrales", "DecorSpiritualis", "PerSe", "Conveniens"]
@english_summary "Because honesty is spiritual beauty and intemperance is the chief disgrace opposed to human beauty, honesty is fittingly (conveniens) reckoned per se an integral part of temperance."
-/
theorem thm_II_II_q145_a4 (M : II_II_Q141_Q145_DeTemperantiaState) (hB : RespondeoBody M) :
    M.honestasParsIntegralisTemperantiae ∧
    M.intemperantiaOpponiturMaximeDecori ∧
    M.causaHonestatisAdTemperantiam = .perSe ∧
    M.causaHonestatisAdTemperantiam ≠ .perAccidens ∧
    M.ordoModalis.conveniens M.honestasParsIntegralisTemperantiae ∧
    M.ordoModalis.possibile M.honestasParsIntegralisTemperantiae := by
  rcases hB.2.2.2.2.2.2.2.2.2 with ⟨hPart, hOpp, hPerSe, hConv⟩
  refine ⟨hPart, hOpp, hPerSe, ?_, hConv, M.ordoModalis.conv_impl_poss _ hConv⟩
  rw [hPerSe]; decide

end FormalSumma.Adjudicated.II_II_Q141_Q145_DeTemperantia
