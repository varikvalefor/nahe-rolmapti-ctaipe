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

\title{le ctaipe be le su'u lo no sambau cu mapti lo ro co'e}
\author{la .varik.\ .VALefor.}

\begin{document}
\maketitle

\begin{abstract}
	ni'o la .varik.\ cu ciksi bau la'oi .Agda.\ fe le se ctaipe be le su'u lo no sambau cu mapti lo ro co'e\dots kei fi tu'a vo'a
\end{abstract}

\section{le vrici}

\begin{code}
open import Level
  using (
    _⊔_
  )
open import Function
  using (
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

\section{le me'oi .postulate.}

\begin{code}
postulate
\end{code}

\subsection{le fancu co su'u mapti}

\subsubsection{le fancu co su'u mapti}
ni'o ro da zo'u ro de zo'u ga jo ctaipe lo mu'oi zoi.\ \AgdaPostulate{Mapti}\ .zoi.\ be da bei de gi da mapti de  .i tolsnuti fa le su'u ranji pe'a smuvrici

\begin{code}
  Mapti : ∀ {a b} → {A : Set a} → {B : Set b} → A → B → Set (a ⊔ b)
\end{code}

\subsubsection{le fancu co su'u tolmapti}
ni'o ro da zo'u ro de zo'u ga jo ctaipe lo mu'oi zoi.\ \AgdaPostulate{Mapti}\ .zoi.\ be da bei de gi da tolmapti de\sds  .i tolsnuti fa le su'u ranji pe'a smuvrici

\begin{code}
  Tolmapti : ∀ {a b} → {A : Set a} → {B : Set b} → A → B → Set (a ⊔ b)
\end{code}

\subsection{le se ctaipe be lo sambau}
ni'o lo ro co'e cu sambau jo cu ctaipe la'oi .\AgdaPostulate{Sambau}.

\begin{code}
  Sambau : Set
\end{code}

\subsection{la'oi .\AgdaPostulate{ProgaTadji}.}
ni'o lo ro co'e cu ctaipe la'oi .\AgdaPostulate{ProgaTadji}.\ jo ke cu co'e ja cu tadji lo su'u zbasu lo proga kei ja cu klesi lo'i proga\sds  .i ranji pe'a smuvrici ki' uzo'e joi le su'u la .varik.\ na birti lo du'u xu kau na'e me'oi .isomorphic.

\begin{code}
  ProgaTadji : Set
\end{code}

\subsection{la'oi .\AgdaPostulate{Obf}.}
ni'o ro da poi ke'a proga zo'u ga jo da mapti la'oi .\AgdaPostulate{Obf}.\ gi lo nu nandu fa lo nu jimpe fi da cu se troci lo prenu je ke zbasu be da je cu cfari

.i si'a ro da poi ke'a sambau zo'u ga jo ctaipe lo me'oi .\AgdaPostulate{Mapti}.\ be da bei la'oi .\AgdaPostulate{Obf}.\ gi da mapti je filri'a lo nu zbasu lo se me'oi .obfuscate.\ je proga

\begin{code}
  Obf : ProgaTadji
\end{code}

\subsection{la'oi .\AgdaPostulate{Obf}.}
ni'o ro da poi ke'a proga zo'u ga jo da mapti la'oi .\AgdaPostulate{Li'armi}.\ gi lia'rmi fa tu'a lo ro te gerna be da

\begin{code}
  Li'armi : ProgaTadji
\end{code}

\subsection{la'o zoi.\ \F{mfm}\ .zoi.}
ni'o la'oi .\F{mfm}.\ ctaipe le su'u lo ro sambau cu mapti lo nu me'oi .obfuscate. kei naja cu tolmapti lo jai li'armi kei noi ke'a se krici ja se jinvi la .varik.  .i ku'i na cfila fa lo ka ce'u toltu'i

.i sa'u nai ru'e la .varik.\ cu co'e ja jinvi le du'u ro da poi ke'a sambau zo'u ga naja frili cumki fa lo nu su'o de zo'u ga je gerna da de gi su'o di zo'u ga je li'armi fa lo du'u de jai rinka di gi de na jai rinka de gi jitfa fa le du'u da mapti lo li'armi co'e jenai zo'e

\begin{code}
  mfm : {s : Sambau} → Mapti s Obf → ¬_ $ Mapti s Li'armi
\end{code}

\section{la'oi .\F{Rolmapti}.}
ni'o ro da poi ke'a sambau zo'u ga jo ctaipe lo me'oi .\F{Rolmapti}.\ be da gi da mapti lo ro tadji be tu'a lo proga

\begin{code}
Rolmapti : Sambau → Set
Rolmapti s = (p : ProgaTadji) → Mapti s p
\end{code}

\section{le ctaipe}

\begin{code}
na-rolmapti : ¬_ $ Σ Sambau Rolmapti
na-rolmapti = λ (s , r) → mfm (r Obf) $ r Li'armi
\end{code}
\end{document}
