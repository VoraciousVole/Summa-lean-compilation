import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw

/-
BlindB formal specification for Summa Theologiae II-II, qq. 123-127 (De Fortitudine).
25 articles | Register: S3_ACTION_LAW_VIRTUE | Authorship: AUTHENTIC_ST.
Pure specification-only module: zero tactics, zero axioms, zero admits.
-/

namespace FormalSumma.BlindB.II_II_Q123_Q127_DeFortitudine

open FormalSumma.Kernel

/-- Modes of Scholastic resolution across non-bijective Disputatio structures. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  | directRespondeo
  deriving DecidableEq, Repr

/-- Respectus tags separating unqualified (`simpliciter`) from qualified (`secundumQuid`) claims. -/
inductive RespectusFortitudinis where
  | generalisConditioOmnisVirtutis
  | specialisCircaTimoremMortis
  | quoadPraeeminentiamInterVirtutes
  | quoadVoluntariumExMetu
  | quoadMartyriumInIntentione
  | quoadDelectationemSpiritualem
  deriving DecidableEq, Repr

/-- Twofold end of a virtuous act (`ST II-II, q. 123, a. 7`). -/
inductive OrdoFinis where
  | finisProximus
  | finisUltimus
  deriving DecidableEq, Repr

/-- Aspect under which suddenness (`repentina`) displays fortitude (`ST II-II, q. 123, a. 9`). -/
inductive AspectusRepentini where
  | exParteOperisEtManifestationis
  | exPartePraemeditationisEtRationis
  deriving DecidableEq, Repr

/-- Two ways to evaluate the perfection of a virtuous act (`ST II-II, q. 124, a. 3`). -/
inductive RatioPerfectionisActus where
  | exGenereActus
  | exParteMotiviImperantis
  deriving DecidableEq, Repr

/-- Core acts of fortitude (`ST II-II, q. 123, a. 6, 10`). -/
inductive ActusFortitudinis where
  | sustinere
  | aggredi
  deriving DecidableEq, Repr

/-- Disputatio link record capturing non-bijective many-to-many resolution topologies. -/
structure NexusDisputatio where
  responsio : String
  obiectum  : String
  modus     : ModusResponsionis
  deriving DecidableEq, Repr

/-- Non-bijective Disputatio schema for an article with explicit propositions for objections, sed contra, and replies. -/
structure SchemaDisputatio (m n k : Nat) where
  obiectum    : Fin m → Prop
  sedContra   : Fin n → Prop
  responsio   : Fin k → Prop
  resolutio   : Fin k → Fin m → Prop
  directeResp : Fin m → Prop

/-- Semantic domain specification for `II-II.q123` through `II-II.q127` (*De Fortitudine*). -/
structure SpecII_II_Q123_Q127_DeFortitudine (U : Type) where
  /-- Agents (`Persona`), habits (`Habitus`), acts (`Actus`), passions (`Motus`), dangers, goods, and sins. -/
  estPersona                  : U → Prop
  estHabitus                  : U → Prop
  estVirtus                   : U → Prop
  estVirtusSpecialis          : U → Prop
  estVirtusCardinalis         : U → Prop
  estVirtusTheologica         : U → Prop
  estPrudentia                : U → Prop
  estIustitia                 : U → Prop
  estTemperantia              : U → Prop
  estFortitudo                : U → Prop
  estFides                    : U → Prop
  estCaritas                  : U → Prop
  estVitium                   : U → Prop
  estPeccatum                 : U → Prop
  estPeccatumMortale          : U → Prop
  estPeccatumVeniale          : U → Prop
  /-- Moral act classification (`actusHumanus` vs `actusHominis`) and voluntariness. -/
  genusActus                  : U → GenusActus
  estVoluntarium              : QualifiedPred U RespectusFortitudinis
  estSecundumSe               : U → Prop
  estOrdinatusSecundumRationem : U → Prop
  estInordinatus              : U → Prop
  adversaturPraeceptoDivino   : U → Prop
  avertitADeo                 : U → Prop
  tollitUsumRationis          : U → Prop
  diminuitVoluntarium         : U → Prop
  diminuitPeccatum            : U → Prop
  excusatAPeccato             : QualifiedPred U RespectusFortitudinis
  /-- Mean of moral virtue (`mediumRationis` vs `mediumRei`). -/
  mediumVirtutis              : U → MediumVirtutis
  /-- Virtue, firmness, goods, and common good. -/
  redditBonumPossessorem      : U → Prop
  redditBonumOpus             : U → Prop
  firmatAnimumInBonoRationis  : U → Prop
  bonumCommune                : U → Prop
  beatitudoUltima             : U → Prop
  habitualiterInest           : U → U → Prop
  propriusActus               : U → ActusFortitudinis → Prop
  difficiliusEtNobilius       : U → U → Prop
  finisActus                  : OrdoFinis → U → U → Prop
  bonumPropriiHabitus         : U → Prop
  propterDeumEtBeatitudinem   : U → Prop
  /-- Passions, dangers, and bodily evils. -/
  estTimor                    : U → Prop
  estAudacia                  : U → Prop
  estIntimiditas              : U → Prop
  estIra                      : U → Prop
  estIraModerataPerRationem   : U → Prop
  estPericulumMortis          : U → Prop
  estPericulumBellicum        : U → Prop
  estAliudMalumCorporale      : U → Prop
  relatumAdMortem             : U → Prop
  estResRepentina             : U → Prop
  circaMateriam               : U → U → Prop
  principaliterCirca          : U → U → Prop
  secundarioCirca             : U → U → Prop
  moderatPassionem            : U → U → Prop
  opponiturFortitudini        : U → Prop
  exDefectuTimoris            : U → Prop
  exExcessuTimoris            : U → Prop
  exExcessuAudaciae           : U → Prop
  exDefectuAmoris             : U → Prop
  exSuperbiaVelHebetudine     : U → Prop
  exSpeVelFidentiaDivina      : U → Prop
  utiturInstrumento           : U → U → Prop
  /-- Delight and sorrow in courageous action. -/
  estDelectatioSpiritualis    : U → Prop
  estDolorCorporalis          : U → Prop
  praeponderatDolori          : U → U → Prop
  impediturAbActualiFruitione : U → Prop
  /-- Fortitude as general condition vs special virtue, and comparison with other virtues. -/
  fortitudoPraedicata         : QualifiedPred U RespectusFortitudinis
  fortitudoExcellit           : QualifiedPred U RespectusFortitudinis
  maiorQuam                   : U → U → Prop
  directioRationis            : U → Prop
  ordinatioAdBonumCommune     : U → Prop
  ratioConceptus              : U → Ratio
  distinctioRationis          : DistinctioReEtRatione U
  /-- Sudden dangers (`repentina`) and premeditation. -/
  manifestatHabitum           : AspectusRepentini → U → Prop
  exDeliberataElectione       : U → Prop
  sinePraemeditatione         : U → Prop
  /-- Martyrdom (`q. 124`). -/
  estMartyrium                : U → Prop
  sustinetMortemProVeritate   : U → Prop
  sustinetPoenamSineMorte     : U → Prop
  estTestimoniumFidei         : U → Prop
  estActusElicitus            : U → U → Prop
  estActusImperatus           : U → U → Prop
  imperiumVirtutis            : U → U → Prop
  perfectioActus              : RatioPerfectionisActus → U → Prop
  estActusMaximaePerfectionis : QualifiedPred U RespectusFortitudinis
  causaMartyrii               : U → Prop
  bonumVirtutisAdDeumRelatum  : U → Prop
  deRationeMartyrii           : U → Prop
  /-- Non-bijective Disputatio payloads for the 5 explicitly flagged articles. -/
  disp_q123_a3                : SchemaDisputatio 3 1 3
  disp_q123_a7                : SchemaDisputatio 3 1 0
  disp_q123_a9                : SchemaDisputatio 3 1 0
  disp_q123_a12               : SchemaDisputatio 3 2 4
  disp_q125_a4                : SchemaDisputatio 3 1 3
  nexus_q123_a3               : List NexusDisputatio
  nexus_q123_a7               : List NexusDisputatio
  nexus_q123_a9               : List NexusDisputatio
  nexus_q123_a12              : List NexusDisputatio
  nexus_q125_a4               : List NexusDisputatio

/-!
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Virtus", "Habitus", "BonumRationis", "ActusHumanus", "SecundumSe"]
@english_summary "Fortitude is a virtue because it firmly binds the human will to the good of reason against the greatest evils, making both its possessor and his work good."
-/
def thesis_II_II_q123_a1 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f : U, S.estFortitudo f →
    S.estHabitus f ∧
    S.firmatAnimumInBonoRationis f ∧
    S.redditBonumPossessorem f ∧
    S.redditBonumOpus f ∧
    S.estVirtus f

/-!
@provenance st_id="II-II.q123.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "VirtusSpecialis", "SecundumQuid", "Simpliciter", "TimorMortis"]
@english_summary "Taken as a general firmness of mind fortitude is a condition of every virtue, but specifically as firmness against the greatest fears of death it is a special virtue."
-/
def thesis_II_II_q123_a2 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f : U, S.estFortitudo f →
    S.fortitudoPraedicata.secundumQuid RespectusFortitudinis.generalisConditioOmnisVirtutis f ∧
    (S.fortitudoPraedicata.secundumQuid RespectusFortitudinis.specialisCircaTimoremMortis f →
      S.estVirtusSpecialis f)

/-!
@provenance st_id="II-II.q123.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Timor", "Audacia", "Motus", "MediumRationis"]
@english_summary "Fortitude is concerned with fears and darings, principally restraining fear and secondarily moderating daring. Non-bijective Disputatio: RES_1 refutes OBJ_1, OBJ_2, and OBJ_3; RES_2 refutes OBJ_2; RES_3 refutes OBJ_3."
-/
def thesis_II_II_q123_a3 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  (∀ f t a : U, S.estFortitudo f → S.estTimor t → S.estAudacia a →
    S.mediumVirtutis f = MediumVirtutis.mediumRationis ∧
    S.principaliterCirca f t ∧
    S.secundarioCirca f a ∧
    S.moderatPassionem f t ∧
    S.moderatPassionem f a) ∧
  (S.disp_q123_a3.responsio (0 : Fin 3) →
    ¬ S.disp_q123_a3.obiectum (0 : Fin 3) ∧
    ¬ S.disp_q123_a3.obiectum (1 : Fin 3) ∧
    ¬ S.disp_q123_a3.obiectum (2 : Fin 3)) ∧
  (S.disp_q123_a3.responsio (1 : Fin 3) →
    ¬ S.disp_q123_a3.obiectum (1 : Fin 3)) ∧
  (S.disp_q123_a3.responsio (2 : Fin 3) →
    ¬ S.disp_q123_a3.obiectum (2 : Fin 3)) ∧
  S.nexus_q123_a3 = [
    ⟨"RES_1", "OBJ_1", ModusResponsionis.refutedPremise⟩,
    ⟨"RES_1", "OBJ_2", ModusResponsionis.refutedPremise⟩,
    ⟨"RES_1", "OBJ_3", ModusResponsionis.refutedPremise⟩,
    ⟨"RES_2", "OBJ_2", ModusResponsionis.refutedPremise⟩,
    ⟨"RES_3", "OBJ_3", ModusResponsionis.refutedPremise⟩
  ]

/-!
@provenance st_id="II-II.q123.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "TimorMortis", "MalumCorporale", "SecundumSe"]
@english_summary "Fortitude is principally concerned with dangers of death as the greatest natural evil, and secondarily with other bodily dangers insofar as they relate to death."
-/
def thesis_II_II_q123_a4 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f d m : U, S.estFortitudo f → S.estPericulumMortis d → S.estAliudMalumCorporale m →
    S.principaliterCirca f d ∧
    (S.relatumAdMortem m → S.secundarioCirca f m) ∧
    ¬ S.principaliterCirca f m

/-!
@provenance st_id="II-II.q123.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "ResBellicae", "PericulumMortis", "BonumCommune"]
@english_summary "Fortitude is properly about dangers of death directly sustained in battle for the common good, and analogously in any direct mortal danger encountered for a good work."
-/
def thesis_II_II_q123_a5 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f b : U, S.estFortitudo f → S.estPericulumBellicum b →
    S.estPericulumMortis b ∧
    S.bonumCommune b ∧
    S.principaliterCirca f b

/-!
@provenance st_id="II-II.q123.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Sustinere", "Aggredi", "ActusHumanus"]
@english_summary "Endurance (sustinere) is the principal act of fortitude, more difficult and nobler than attack (aggredi) because one endures something stronger, present, and longer."
-/
def thesis_II_II_q123_a6 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f actS actA : U, S.estFortitudo f →
    S.propriusActus actS ActusFortitudinis.sustinere →
    S.propriusActus actA ActusFortitudinis.aggredi →
    S.genusActus actS = GenusActus.actusHumanus ∧
    S.genusActus actA = GenusActus.actusHumanus ∧
    S.difficiliusEtNobilius actS actA

/-!
@provenance st_id="II-II.q123.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Habitus", "Beatitudo", "FinisProximus", "FinisUltimus"]
@english_summary "The brave man acts for the good of his own habit as proximate end and for beatitude or God as ultimate end. Non-bijective Disputatio: 0 separate replies; all 3 objections resolved directly in the respondeo."
-/
def thesis_II_II_q123_a7 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  (∀ f act endP endU : U, S.estFortitudo f →
    S.finisActus OrdoFinis.finisProximus act endP →
    S.finisActus OrdoFinis.finisUltimus act endU →
    S.bonumPropriiHabitus endP ∧
    (S.beatitudoUltima endU ∨ S.propterDeumEtBeatitudinem endU)) ∧
  S.disp_q123_a7.directeResp (0 : Fin 3) ∧
  S.disp_q123_a7.directeResp (1 : Fin 3) ∧
  S.disp_q123_a7.directeResp (2 : Fin 3) ∧
  S.nexus_q123_a7 = [
    ⟨"RESPONDEO", "OBJ_1", ModusResponsionis.directRespondeo⟩,
    ⟨"RESPONDEO", "OBJ_2", ModusResponsionis.directRespondeo⟩,
    ⟨"RESPONDEO", "OBJ_3", ModusResponsionis.directRespondeo⟩
  ]

/-!
@provenance st_id="II-II.q123.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Delectatio", "Tristitia", "Ratio", "Motus"]
@english_summary "The brave man has spiritual delight in the virtuous act outweighing bodily sorrow, although sensible sorrow can impede actual fruition of that delight."
-/
def thesis_II_II_q123_a8 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f act del dol : U, S.estFortitudo f → S.genusActus act = GenusActus.actusHumanus →
    S.estDelectatioSpiritualis del → S.estDolorCorporalis dol →
    S.praeponderatDolori del dol ∧
    (S.impediturAbActualiFruitione act → S.estDelectatioSpiritualis del)

/-!
@provenance st_id="II-II.q123.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Repentina", "Habitus", "Habitualiter", "Ratio"]
@english_summary "Sudden occurrences especially manifest the habit of fortitude because they leave no room for premeditation, though premeditated endurance more clearly exhibits deliberate rational choice. Non-bijective Disputatio: 0 separate replies; all 3 objections resolved directly in the respondeo."
-/
def thesis_II_II_q123_a9 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  (∀ f x : U, S.estFortitudo f → S.estResRepentina x →
    (S.sinePraemeditatione x →
      S.manifestatHabitum AspectusRepentini.exParteOperisEtManifestationis x) ∧
    (S.exDeliberataElectione x →
      S.manifestatHabitum AspectusRepentini.exPartePraemeditationisEtRationis x)) ∧
  S.disp_q123_a9.directeResp (0 : Fin 3) ∧
  S.disp_q123_a9.directeResp (1 : Fin 3) ∧
  S.disp_q123_a9.directeResp (2 : Fin 3) ∧
  S.nexus_q123_a9 = [
    ⟨"RESPONDEO", "OBJ_1", ModusResponsionis.directRespondeo⟩,
    ⟨"RESPONDEO", "OBJ_2", ModusResponsionis.directRespondeo⟩,
    ⟨"RESPONDEO", "OBJ_3", ModusResponsionis.directRespondeo⟩
  ]

/-!
@provenance st_id="II-II.q123.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Ira", "Ratio", "Aggredi", "Sustinere"]
@english_summary "Fortitude uses anger moderated by reason instrumentally in the act of attack (aggredi), not immoderate anger and not in endurance (sustinere) where reason acts alone."
-/
def thesis_II_II_q123_a10 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f ira act : U, S.estFortitudo f → S.estIra ira →
    (S.propriusActus act ActusFortitudinis.aggredi ∧ S.estIraModerataPerRationem ira →
      S.utiturInstrumento f ira) ∧
    (S.propriusActus act ActusFortitudinis.sustinere →
      ¬ S.utiturInstrumento f ira) ∧
    (¬ S.estIraModerataPerRationem ira →
      ¬ S.utiturInstrumento f ira)

/-!
@provenance st_id="II-II.q123.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "VirtusCardinalis", "FirmitasAnimi", "TimorMortis"]
@english_summary "Fortitude is a cardinal virtue because firmness of mind against the greatest danger (death) is both a general condition of virtue and a principal moral matter."
-/
def thesis_II_II_q123_a11 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f d : U, S.estFortitudo f → S.estPericulumMortis d →
    S.firmatAnimumInBonoRationis f ∧
    S.principaliterCirca f d ∧
    S.estVirtusCardinalis f

/-!
@provenance st_id="II-II.q123.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "VirtusCardinalis", "Prudentia", "Iustitia", "Temperantia", "Simpliciter", "SecundumQuid"]
@english_summary "Fortitude does not surpass all virtues simpliciter (being ordered beneath prudence, justice, and theological virtues), yet surpasses temperance and excels secundum quid in firmness against great difficulties. Non-bijective Disputatio: 3 OBJ, 2 SC, 4 RES; RES_3 concedes OBJ_3 secundum quid and RES_4 qualifies SC_1."
-/
def thesis_II_II_q123_a12 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  (∀ f p j t : U, S.estFortitudo f → S.estPrudentia p → S.estIustitia j → S.estTemperantia t →
    ¬ S.fortitudoExcellit.simpliciter f ∧
    S.fortitudoExcellit.secundumQuid RespectusFortitudinis.quoadPraeeminentiamInterVirtutes f ∧
    S.maiorQuam p f ∧
    S.maiorQuam j f ∧
    S.maiorQuam f t ∧
    S.directioRationis p ∧
    S.ordinatioAdBonumCommune j) ∧
  (S.disp_q123_a12.responsio (0 : Fin 4) → ¬ S.disp_q123_a12.obiectum (0 : Fin 3)) ∧
  (S.disp_q123_a12.responsio (1 : Fin 4) → ¬ S.disp_q123_a12.obiectum (1 : Fin 3)) ∧
  (S.disp_q123_a12.responsio (2 : Fin 4) → S.disp_q123_a12.obiectum (2 : Fin 3)) ∧
  (S.disp_q123_a12.responsio (3 : Fin 4) → S.disp_q123_a12.sedContra (0 : Fin 2)) ∧
  S.nexus_q123_a12 = [
    ⟨"RES_1", "OBJ_1", ModusResponsionis.refutedPremise⟩,
    ⟨"RES_2", "OBJ_2", ModusResponsionis.refutedPremise⟩,
    ⟨"RES_3", "OBJ_3", ModusResponsionis.concededSecundumQuid⟩,
    ⟨"RES_4", "SC_1", ModusResponsionis.qualifiedSedContra⟩
  ]

/-!
@provenance st_id="II-II.q124.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Virtus", "Veritas", "Iustitia", "ActusHumanus"]
@english_summary "Martyrdom is an act of virtue because it consists in standing firmly in truth and justice against persecutors even unto death."
-/
def thesis_II_II_q124_a1 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ m : U, S.estMartyrium m →
    S.genusActus m = GenusActus.actusHumanus ∧
    S.sustinetMortemProVeritate m ∧
    S.firmatAnimumInBonoRationis m ∧
    S.estOrdinatusSecundumRationem m

/-!
@provenance st_id="II-II.q124.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Fortitudo", "Fides", "Caritas", "Imperium"]
@english_summary "Martyrdom is elicited by fortitude as its proper virtue sustaining the fear of death, and commanded by faith and charity as moving virtue."
-/
def thesis_II_II_q124_a2 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ m f fi c : U, S.estMartyrium m → S.estFortitudo f → S.estFides fi → S.estCaritas c →
    S.estActusElicitus m f ∧
    (S.estActusImperatus m fi ∨ S.estActusImperatus m c) ∧
    (S.imperiumVirtutis c m ∨ S.imperiumVirtutis fi m)

/-!
@provenance st_id="II-II.q124.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Caritas", "Fortitudo", "Perfectio", "Imperium"]
@english_summary "Considered strictly ex genere actus martyrdom belongs to fortitude rather than the highest virtue, but considered ex parte motivi (commanded by charity) it is an act of the greatest perfection."
-/
def thesis_II_II_q124_a3 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ m : U, S.estMartyrium m →
    ¬ S.perfectioActus RatioPerfectionisActus.exGenereActus m ∧
    S.perfectioActus RatioPerfectionisActus.exParteMotiviImperantis m ∧
    S.estActusMaximaePerfectionis.secundumQuid RespectusFortitudinis.quoadMartyriumInIntentione m

/-!
@provenance st_id="II-II.q124.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Mors", "Essentia", "TestimoniumFidei", "Simpliciter"]
@english_summary "Actual death is essential (de ratione) to martyrdom simpliciter, because a witness of faith shows contempt for all temporal goods up to bodily life itself."
-/
def thesis_II_II_q124_a4 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ m d p : U, S.estMartyrium m → S.estPericulumMortis d → S.sustinetPoenamSineMorte p →
    S.estTestimoniumFidei m ∧
    S.deRationeMartyrii d ∧
    ¬ S.deRationeMartyrii p

/-!
@provenance st_id="II-II.q124.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Fides", "Veritas", "BonumVirtutis", "Causa"]
@english_summary "Faith is not the exclusive narrow cause of martyrdom; any truth or good of virtue referred to God can be a true cause of martyrdom."
-/
def thesis_II_II_q124_a5 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ m fi b : U, S.estMartyrium m → S.estFides fi → S.bonumVirtutisAdDeumRelatum b →
    S.causaMartyrii fi ∧
    S.causaMartyrii b

/-!
@provenance st_id="II-II.q125.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "Peccatum", "Inordinatio", "Ratio", "Motus"]
@english_summary "Fear is a sin insofar as it is inordinate and deviates from the order of reason, fleeing what reason dictates should be endured; ordered fear is not a sin."
-/
def thesis_II_II_q125_a1 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ t : U, S.estTimor t →
    (S.estPeccatum t ↔ S.estInordinatus t) ∧
    (S.estOrdinatusSecundumRationem t → ¬ S.estPeccatum t)

/-!
@provenance st_id="II-II.q125.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "Peccatum", "Fortitudo", "Vitium", "Oppositio"]
@english_summary "The sin of inordinate fear (excess of fear regarding dangers of death) is directly opposed to the virtue of fortitude."
-/
def thesis_II_II_q125_a2 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ t : U, S.estTimor t → S.estPeccatum t → S.exExcessuTimoris t →
    S.estVitium t ∧ S.opponiturFortitudini t

/-!
@provenance st_id="II-II.q125.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "PeccatumMortale", "PeccatumVeniale", "Caritas", "Praeceptum"]
@english_summary "Inordinate fear is a mortal sin when it turns the will away from God or violates a necessary divine precept, and venial when its disorder remains compatible with charity."
-/
def thesis_II_II_q125_a3 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ t : U, S.estTimor t → S.estPeccatum t →
    ((S.avertitADeo t ∨ S.adversaturPraeceptoDivino t) → S.estPeccatumMortale t) ∧
    ((¬ S.avertitADeo t ∧ ¬ S.adversaturPraeceptoDivino t) → S.estPeccatumVeniale t)

/-!
@provenance st_id="II-II.q125.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "Voluntarium", "Simpliciter", "SecundumQuid", "ExcusatioPeccati"]
@english_summary "Acts done from fear remain simpliciter voluntary and therefore fear does not excuse from sin simpliciter, though it diminishes sin insofar as it diminishes voluntariness and excuses secundum quid when it removes the use of reason. Non-bijective Disputatio: RES_1 refutes OBJ_1; RES_2 refutes OBJ_1, OBJ_2, and OBJ_3; RES_3 refutes OBJ_3."
-/
def thesis_II_II_q125_a4 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  (∀ t act : U, S.estTimor t → S.genusActus act = GenusActus.actusHumanus →
    S.estVoluntarium.simpliciter act ∧
    ¬ S.excusatAPeccato.simpliciter act ∧
    (S.diminuitVoluntarium act → S.diminuitPeccatum act) ∧
    (S.tollitUsumRationis act →
      S.excusatAPeccato.secundumQuid RespectusFortitudinis.quoadVoluntariumExMetu act)) ∧
  (S.disp_q125_a4.responsio (0 : Fin 3) →
    ¬ S.disp_q125_a4.obiectum (0 : Fin 3)) ∧
  (S.disp_q125_a4.responsio (1 : Fin 3) →
    ¬ S.disp_q125_a4.obiectum (0 : Fin 3) ∧
    ¬ S.disp_q125_a4.obiectum (1 : Fin 3) ∧
    ¬ S.disp_q125_a4.obiectum (2 : Fin 3)) ∧
  (S.disp_q125_a4.responsio (2 : Fin 3) →
    ¬ S.disp_q125_a4.obiectum (2 : Fin 3)) ∧
  S.nexus_q125_a4 = [
    ⟨"RES_1", "OBJ_1", ModusResponsionis.refutedPremise⟩,
    ⟨"RES_2", "OBJ_1", ModusResponsionis.refutedPremise⟩,
    ⟨"RES_2", "OBJ_2", ModusResponsionis.refutedPremise⟩,
    ⟨"RES_2", "OBJ_3", ModusResponsionis.refutedPremise⟩,
    ⟨"RES_3", "OBJ_3", ModusResponsionis.refutedPremise⟩
  ]

/-!
@provenance st_id="II-II.q126.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intimiditas", "Timor", "Amor", "Peccatum", "Superbia"]
@english_summary "Because fear arises from love, fearlessness from defect of love, pride, or dullness of mind is a sin, whereas absence of fear grounded in divine trust or rational courage is not sinful."
-/
def thesis_II_II_q126_a1 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ i : U, S.estIntimiditas i →
    ((S.exDefectuAmoris i ∨ S.exSuperbiaVelHebetudine i) → S.estPeccatum i) ∧
    (S.exSpeVelFidentiaDivina i → ¬ S.estPeccatum i)

/-!
@provenance st_id="II-II.q126.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intimiditas", "Fortitudo", "MediumRationis", "Vitium"]
@english_summary "Fearlessness as defect of fear is a vice directly opposed to fortitude, which maintains the mean of reason in fears and darings."
-/
def thesis_II_II_q126_a2 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ i f : U, S.estIntimiditas i → S.estFortitudo f →
    S.mediumVirtutis f = MediumVirtutis.mediumRationis ∧
    S.exDefectuTimoris i ∧
    S.estVitium i ∧
    S.opponiturFortitudini i

/-!
@provenance st_id="II-II.q127.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Audacia", "Peccatum", "Ratio", "Motus", "SecundumSe"]
@english_summary "Daring as a passion is indifferent secundum se, becoming virtuous when ordered by reason and sinful when exceeding the rule of reason."
-/
def thesis_II_II_q127_a1 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ a : U, S.estAudacia a →
    (¬ S.estSecundumSe a → ¬ S.estPeccatum a) ∧
    (S.estInordinatus a → S.estPeccatum a) ∧
    (S.estOrdinatusSecundumRationem a → ¬ S.estPeccatum a)

/-!
@provenance st_id="II-II.q127.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Audacia", "Fortitudo", "MediumRationis", "Vitium", "Oppositio"]
@english_summary "Inordinate daring as excess beyond the mean of reason is a vice directly opposed to fortitude."
-/
def thesis_II_II_q127_a2 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ a f : U, S.estAudacia a → S.estFortitudo f → S.exExcessuAudaciae a →
    S.mediumVirtutis f = MediumVirtutis.mediumRationis ∧
    S.estVitium a ∧
    S.opponiturFortitudini a

end FormalSumma.BlindB.II_II_Q123_Q127_DeFortitudine
