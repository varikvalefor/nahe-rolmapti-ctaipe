\documentclass{article}

\usepackage{ar}
\usepackage[bw]{agda}
\usepackage{ifsym}
\usepackage{amsmath}
\usepackage{amssymb}
\usepackage{parskip}
\usepackage{mathabx}
\usepackage{unicode-math}
\usepackage{newunicodechar}

\newunicodechar{λ}{\ensuremath{\mathnormal\lambda}}
\newunicodechar{∷}{\ensuremath{\mathnormal\Colon}}
\newunicodechar{𝕍}{\ensuremath{\mathnormal{\mathbb V}}}
\newunicodechar{∋}{\ensuremath{\mathnormal\ni}}
\newunicodechar{∃}{\ensuremath{\mathnormal\exists}}
\newunicodechar{⟨}{\ensuremath{\mathnormal\langle}}
\newunicodechar{⟩}{\ensuremath{\mathnormal\rangle}}
\newunicodechar{≡}{\ensuremath{\mathnormal\equiv}}
\newunicodechar{∎}{\ensuremath{\mathnormal\blacksquare}}
\newunicodechar{𝔽}{\ensuremath{\mathnormal{\mathbb F}}}
\newunicodechar{𝕄}{\ensuremath{\mathnormal{\mathbb M}}}
\newunicodechar{ℕ}{\ensuremath{\mathnormal{\mathbb N}}}
\newunicodechar{𝕊}{\ensuremath{\mathnormal{\mathbb S}}}
\newunicodechar{𝕃}{\ensuremath{\mathnormal{\mathbb L}}}
\newunicodechar{𝔹}{\ensuremath{\mathnormal{\mathbb B}}}
\newunicodechar{ν}{\ensuremath{\mathnormal\nu}}
\newunicodechar{μ}{\ensuremath{\mathnormal\mu}}
\newunicodechar{τ}{\ensuremath{\mathnormal\tau}}
\newunicodechar{∸}{\ensuremath{\mathnormal\dotdiv}}
\newunicodechar{ᵇ}{\ensuremath{\mathnormal{^\AgdaFontStyle{b}}}}
\newunicodechar{ˡ}{\ensuremath{\mathnormal{^\AgdaFontStyle{l}}}}
\newunicodechar{ʳ}{\ensuremath{\mathnormal{^\AgdaFontStyle{r}}}}
\newunicodechar{≥}{\ensuremath{\mathnormal\geq}}
\newunicodechar{≮}{\ensuremath{\mathnormal\nless}}
\newunicodechar{ϕ}{\ensuremath{\mathnormal\phi}}
\newunicodechar{∧}{\ensuremath{\mathnormal\wedge}}
\newunicodechar{∣}{\ensuremath{\mathnormal |}}
\newunicodechar{∘}{\ensuremath{\mathnormal\circ}}
\newunicodechar{∀}{\ensuremath{\mathnormal\forall}}
\newunicodechar{ℓ}{\ensuremath{\mathnormal\ell}}
\newunicodechar{σ}{\ensuremath{\mathnormal\sigma}}
\newunicodechar{π}{\ensuremath{\mathnormal\pi}}
\newunicodechar{α}{\ensuremath{\mathnormal\alpha}}
\newunicodechar{₀}{\ensuremath{\mathnormal{_0}}}
\newunicodechar{₁}{\ensuremath{\mathnormal{_1}}}
\newunicodechar{₂}{\ensuremath{\mathnormal{_2}}}
\newunicodechar{₃}{\ensuremath{\mathnormal{_3}}}
\newunicodechar{∈}{\ensuremath{\mathnormal\in}}
\newunicodechar{⊆}{\ensuremath{\mathnormal\subseteq}}
\newunicodechar{ᵢ}{\ensuremath{\mathnormal{_\AgdaFontStyle{i}}}}
\newunicodechar{ₗ}{\ensuremath{\mathnormal{_\AgdaFontStyle{l}}}}
\newunicodechar{ₓ}{\ensuremath{\mathnormal{_\AgdaFontStyle{x}}}}
\newunicodechar{ᵥ}{\ensuremath{\mathnormal{_\AgdaFontStyle{v}}}}
\newunicodechar{ₘ}{\ensuremath{\mathnormal{_\AgdaFontStyle{m}}}}
\newunicodechar{ₚ}{\ensuremath{\mathnormal{_\AgdaFontStyle{p}}}}
\newunicodechar{≤}{\ensuremath{\mathnormal\leq}}
\newunicodechar{⍉}{\ensuremath{\mathnormal{∘\hspace{-0.455em}\backslash}}}
\newunicodechar{≟}{\ensuremath{\mathnormal{\stackrel{?}{=}}}}
\newunicodechar{δ}{\ensuremath{\mathnormal\delta}}
\newunicodechar{⇒}{\ensuremath{\mathnormal\Rightarrow}}
\newunicodechar{⇐}{\ensuremath{\mathnormal\Leftarrow}}
\newunicodechar{↔}{\ensuremath{\mathnormal\leftrightarrow}}
\newunicodechar{≰}{\ensuremath{\mathnormal\nleq}}
\newunicodechar{⦃}{\ensuremath{\mathnormal{\lbrace\hspace{-0.3em}|}}}
\newunicodechar{⦄}{\ensuremath{\mathnormal{|\hspace{-0.3em}\rbrace}}}
\newunicodechar{▹}{\ensuremath{\mathnormal\triangleright}}
\newunicodechar{⊓}{\ensuremath{\mathnormal\sqcap}}
\newunicodechar{⊎}{\ensuremath{\mathnormal\uplus}}
\newunicodechar{⍨}{\ensuremath{\raisebox{-0.25ex}{\ddot\sim}}}
\newunicodechar{⁇}{\ensuremath{\mathnormal{?\hspace{-0.3em}?}}}
\newunicodechar{⊤}{\ensuremath{\mathnormal{\top}}}
\newunicodechar{⊥}{\ensuremath{\mathnormal{\bot}}}
\newunicodechar{⊢}{\ensuremath{\mathnormal{\vdash}}}
\newunicodechar{⊣}{\ensuremath{\mathnormal{\dashv}}}
\newunicodechar{⊔}{\ensuremath{\mathnormal{\sqcup}}}

\newcommand\Sym\AgdaSymbol
\newcommand\D\AgdaDatatype
\newcommand\F\AgdaFunction
\newcommand\B\AgdaBound
\newcommand\IC\AgdaInductiveConstructor
\newcommand\OpF[1]{\AgdaOperator{\F{#1}}}

\newcommand\sds{\spacefactor\sfcode`.\ \space}

\title{le ctaipe be le su'u lo no sambau cu mapti lo ro co'e / The Proof of that No Programming Language is Appropriate for All Things}
\author{la .varik.\ .VALefor.}

\begin{document}
\maketitle

\begin{abstract}
	\noindent
	ni'o la .varik.\ cu ciksi bau la'oi .Agda.\ fe le se ctaipe be fi tu'a vo'a fe le su'u lo no sambau cu mapti lo ro co'e\dots kei fi tu'a vo'a / VARIK defines (via Agda) the proof (under the context/assumptions/postulates of VARIK) of that no programming language is appropriate for all things.
\end{abstract}

\section{le su'u na cpedu lo nu tugni / That Agreeing is Not Requested}
\paragraph{la .lojban.}
ni'o la .varik.\ cu pilno lo velcki be lo ctaipe lo nu vo'a ciksi lo ve jinvi be ri\sds  .i cumki fa lo nu cinri fa lo ve jinvi\sds  .i ku'i na sarcu fa lo nu tugni la .varik.\ ja cu smimlu la .varik.\ tu'a lo co'e ja cmuzilkri\sds  .i cumki fa lo nu mapti la .varik.\ jenai lo prenu jenai du be ri

\paragraph{English}
VARIK uses (for explaining the reasoning/epistemology of VARIK) definitions of proofs.  A thing which is possible is that the epistemology/reasoning is interesting.  But agreeing (with VARIK) or resembling (in axiom/opinion stuff) is not necessary.  That (a thing is appropriate for VARIK and is not appropriate for prenu which are not VARIK) is possible.

\section{le vrici / The Miscellaneous}

\begin{code}
open import Level
  using (
    suc;
    _⊔_
  )
open import Function
  using (
    _∘_;
    _$_
  )
open import Data.Product
  using (
    _,_;
    Σ
  )
open import Relation.Nullary
  using (
    ¬_
  )
\end{code}

\section{le fancu co su'u mapti / The Appropriateness Function}
\paragraph{la .lojban.}
ni'o ro da zo'u ro de zo'u ga jo ga je mapti fa lo mu'oi zoi.\ \AgdaRecord{MaptiR}\ .zoi.\ be da bei de gi ctaipe lo mu'oi zoi.\ \AgdaPostulate{Mapti}\ .zoi.\ be da bei de gi da mapti de  .i tolsnuti fa le su'u ranji pe'a smuvrici

\paragraph{English}
For all \B b, for all \B c, if-and-only-if \AgdaRecord{MaptiR} \B b \B c is appropriate, and a proof of \AgdaPostulate{Mapti} \B b \B c exists, then \B b is appropriate for \B c.  Being vague is intentional.

\begin{code}
record MaptiR {a b}
              (A : Set a)
              (B : A → Set b) :
              Set (suc a ⊔ suc b) where
  field
    Mapti : (x : A) → B x → Set (a ⊔ b)

Mapti : ∀ {a b} → {A : Set a} → {B : A → Set b}
      → ⦃ MaptiR A B ⦄
      → (x : A)
      → B x
      → Set (a ⊔ b)
Mapti ⦃ M ⦄ = MaptiR.Mapti M
\end{code}

\subsection{le se ctaipe pe lo su'u frili / The Types regarding Being Easy}
\paragraph{la .lojban.}
ni'o ro da zo'u ga jo ctaipe lo me'oi .\AgdaPostulate{Jmifrili}.\ be da gi frili fa lo nu jimpe fi da

\paragraph{la .lojban.}
For all \B d, a proof of \AgdaPostulate{Jmifrili} \B d exists iff understanding about \B d is easy.

\begin{code}
postulate
  Jmifrili : ∀ {a} → {A : Set a} → A → Set a
\end{code}

\section{le se ctaipe be lo sambau / The Type of Programming Languages}
\paragraph{la .lojban.}
ni'o lo ro co'e cu sambau jo cu ctaipe la'oi .\AgdaPostulate{Sambau}.

\paragraph{English}
\AgdaPostulate{Sambau} is the type of computer programs.

\begin{code}
postulate
  Sambau : Set
\end{code}

\section{la'oi .\AgdaPostulate{ProgaTadji}.}
\paragraph{la .lojban.}
ni'o lo ro co'e cu ctaipe la'oi .\AgdaPostulate{ProgaTadji}.\ jo ke cu co'e ja cu tadji lo su'u zbasu lo proga kei ja cu klesi lo'i proga\sds  .i ranji pe'a smuvrici ki' uzo'e joi le su'u la .varik.\ na birti lo du'u xu kau na'e me'oi .isomorphic.

\paragraph{English}
\AgdaPostulate{ProgaTadji} is the type of methods/paradigms/approaches/whatever (of writing computer programs)\ldots or classes of computer programs.  The justification of being vague is relevant to that (VARIK is not certain about whether the things are not isomorphic).

\paragraph{le velcki / the definition}
${}$

\begin{code}
  ProgaTadji : Set
\end{code}

\subsection{la'oi .\AgdaPostulate{Obf}.}
\subsubsection{la .lojban.}
ni'o ro da poi ke'a proga zo'u ga jo da mapti la'oi .\AgdaPostulate{Obf}.\ gi lo nu nandu fa lo nu jimpe fi da cu se troci lo prenu je ke zbasu be da je cu cfari

.i si'au ro da poi ke'a sambau zo'u ga jo ctaipe lo me'oi .\AgdaPostulate{Mapti}.\ be da bei la'oi .\AgdaPostulate{Obf}.\ gi da mapti je filri'a lo nu zbasu lo se me'oi .obfuscate.\ je proga

\subsubsection{English}
For all programming languages \B p, a proof of \AgdaPostulate{Mapti} \B p exists if-and-only-if $p$ ``fits'' facilitates writing stuff which is obfuscated.

\subsubsection{le velcki / The Definition}

\begin{code}
  Obf : ProgaTadji
\end{code}

\subsection{la'oi .\AgdaPostulate{Li'armi}.}
\paragraph{la .lojban}
ni'o ro da poi ke'a sambau zo'u ga jo da mapti la'oi .\AgdaPostulate{Li'armi}.\ gi lia'rmi fa tu'a lo ro te gerna be da

\paragraph{English}
For all programming languages $p$, $p$ ``fits'' \AgdaPostulate{Li'armi} if and only if all things which are grammatical with regard to $p$ are obvious.

\paragraph{le velcki / the definition}
${}$

\begin{code}
  Li'armi : ProgaTadji
\end{code}

\section{zo'e je le su'u mapti fancu pe lo sambau joi lo tadji}
\paragraph{la .lojban.}
ni'o ro da zo'u ro de zo'u ctaipe lo mu'oi zoi.\ \AgdaPostulate{PMapti}\ .zoi. be d abei de gi da jai filri'a lo nu ciksi fo lo mapti be de  .i la'oi .\F{progaMaptiR}.\ jai filri'a tu'a la'oi .\AgdaPostulate{PMapti}.

\paragraph{English}
For all \B x, for all \B z, a proof of \AgdaPostulate{PMapti} \B x \B z\ exists iff \B x facilitates writing definitions which are in accordance with \B z.  \F{progaMaptiR} facilitates using \AgdaPostulate{PMapti}.

\paragraph{le velcki / The Definition}
${}$

\begin{code}
postulate
  PMapti : Sambau → ProgaTadji → Set

instance
  progaMaptiR : MaptiR Sambau $ λ _ → ProgaTadji
  progaMaptiR = record {Mapti = PMapti}
\end{code}

\section{le se ctaipe be lo samselpla / The Types of Source Code}
\paragraph{la .lojban.}
ni'o ro da zo'u lo me'oi .\AgdaPostulate{Samselpla}.\ be da cu se ctaipe lo samselpla je te gerna be da

\paragraph{English}
For all \B s, \AgdaPostulate{Samselpla} \B s is the type of source code which is grammatical with regard to the grammar of \B s.

\paragraph{le velcki / The Definition}
${}$

\begin{code}
postulate
  Samselpla : Sambau → Set
\end{code}

\section{lo se sruma be fi lo sambau joi lo samselpla / Assumptions/Postulates regarding Programming Languages and Source Code}

\subsection{tu'a la'oi .\AgdaPostulate{Obf}.}
\paragraph{la .lojban.}
ni'o la .varik.\ cu krici ja jinvi le du'u ro da poi ke'a sambau zo'u ga naja da mapti la'oi .\AgdaPostulate{Obf}.\ gi su'o da poi ke'a te gerna da zo'u na'e frili fa lo nu jimpe fi da

\paragraph{English}
VARIK belives/opines/whatever that for all programming languages $s$, if $s$ is in accordance with \AgdaPostulate{Obf}, then some thing (which is grammatical with regard to $s$) $p$ exists such that understanding about $p$ is not easy.

\paragraph{le velcki / The Definition}
${}$

\begin{code}
postulate
  obf-na-jmifrili : {s : Sambau}
                  → Mapti s Obf
                  → Σ (Samselpla s) $ ¬_ ∘ Jmifrili
\end{code}

\subsection{tu'a la'oi .\AgdaPostulate{Li'armi}.}
\paragraph{la .lojban.}
ni'o la .varik.\ cu krici ja jinvi le du'u ro da poi ke'a sambau zo'u ga naja da mapti la'oi .\AgdaPostulate{Li'armi}.\ gi ro da poi ke'a te gerna da zo'u frili fa lo nu jimpe fi da

\paragraph{English}
VARIK belives/opines/whatever that for all programming languages $s$, if $s$ is in accordance with \AgdaPostulate{Li'armi}, then for every thing (which is grammatical with regard to $s$) $p$, understanding about $p$ is easy.

\paragraph{le velcki / The Definition}
${}$

\begin{code}
postulate
  li'armi-jmifrili : {s : Sambau}
                   → Mapti s Li'armi
                   → (x : Samselpla s)
                   →  Jmifrili x
\end{code}

\section{la'oi .\F{mfm}.}
\subsubsection{la .lojban.}
ni'o la'oi .\F{mfm}.\ ctaipe fi tu'a la .varik.\ fe le su'u lo ro sambau cu mapti lo nu me'oi .obfuscate. kei naja cu na'e mapti lo jai li'armi kei noi ke'a se krici ja se jinvi la .varik.  .i ku'i na cfila fa lo ka ce'u toltu'i  .i la .varik.\ na cpedu ja djica lo nu panra vo'a

\subsubsection{English}
\F{mfm} is a proof (under the stuff which is believed/opined/accepted by VARIK) of that (for all programming languages $x$, $x$ is appropriate for obfuscating only if $p$ is not appropriate for some thing which is obvious) (which is opined by VARIK).  But disagreeing is not a flaw.  VARIK does not request or desire that VARIK is resembled.

\subsubsection{le velcki / The Definition}

\begin{code}
mfm : {s : Sambau} → Mapti s Obf → ¬_ $ Mapti s Li'armi
mfm om lm = Σ.proj₂ onj $ li'armi-jmifrili lm _
  where
  onj = obf-na-jmifrili om
\end{code}

\section{le ctaipe / The Proof}
\subsection{le velski / The Descriptions}
\paragraph{la .lojban.}
ni'o sa'u la'o zoi.\ \F{na-rolmapti}\ .zoi.\ ctaipe fi zo'e pe le papri fe le su'u lo no sambau cu mapti lo ro proga tadji

\paragraph{English}
SIMPLIFICATION.\@  \F{na-rolmapti} is a proof (under the assumptions/ideas of the paper) of that (no programming language $p$ exists such that $p$ is appropriate for all paradigms/styles).

\subsection{le velcki / The Definition}

\begin{code}
na-rolmapti : ¬_ $ Σ Sambau $ λ s → (p : ProgaTadji) → Mapti s p
na-rolmapti (_ , r) = mfm (r Obf) $ r Li'armi
\end{code}

\section{le pinka / Comments}
\paragraph{la .lojban.}
ni'o la .varik.\ cu co'e ja jinvi le du'u lo su'o sambau cu mapti lo su'o prenu je cu na'e mapti lo su'o prenu jenai du be ri\sds kei je le du'u lo smuni bangu cu smimlu

VARIK opines/whatever that some programming languages are appropriate for some prenu $x$ and are non-appropriate for some prenu which is not $x$.  Additionally, VARIK opines/whatever that semantic languages are similar.
\end{document}
