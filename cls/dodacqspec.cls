%% dodacqspec.cls — MIL-STD-961E-style specification class with numbered,
%% cross-referenceable "shall" requirements. Builds on dodacqdoc.cls.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{dodacqspec}[2026/08/14 v0.1 DoW specification class]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{dodacqdoc}}
\ProcessOptions\relax
\LoadClass{dodacqdoc}

%% ------------------------------------------------------ requirement macros --
%% \ReqPrefix{SSS} sets the ID prefix. \req[label]{The system shall ...}
%% renders "SSS-0010  The system shall ..." with auto-incremented, gap-numbered
%% IDs (increments of 10 so requirements can be inserted later without
%% renumbering). \reqref{label} cites the ID, e.g., in a VCRM.
\newcounter{dodreq}
\def\dods@prefix{REQ}
\newcommand\ReqPrefix[1]{\def\dods@prefix{#1}}
\newcommand\dods@fmtnum{\ifnum\value{dodreq}<1000 0\fi
  \ifnum\value{dodreq}<100 0\fi \ifnum\value{dodreq}<10 0\fi \arabic{dodreq}}
\newcommand\reqid{\dods@prefix-\dods@fmtnum}
\newcommand\req[2][]{%
  \addtocounter{dodreq}{10}%
  \par\medskip\noindent
  \begin{tabular}{@{}p{1.1in}@{}p{5in}@{}}
    \textbf{\reqid} & #2\\
  \end{tabular}%
  \ifx\relax#1\relax\else
    \expandafter\gdef\csname dodreq@#1\endcsname{\dods@prefix-\dods@fmtnum}%
  \fi\par\medskip}
\newcommand\reqref[1]{%
  \ifcsname dodreq@#1\endcsname\csname dodreq@#1\endcsname
  \else\textbf{??}\fi}

%% ------------------------------------------------------ MIL-STD-961E scope --
%% Convenience: emit the six fixed MIL-STD-961E top-level sections.
\newcommand\specsections{%
  \section{Scope}
  \section{Applicable Documents}
  \section{Requirements}
  \section{Verification}
  \section{Packaging}
  \section{Notes}}

%% VCRM verification-method abbreviations
\newcommand\vmI{I}   % Inspection
\newcommand\vmA{A}   % Analysis
\newcommand\vmD{D}   % Demonstration
\newcommand\vmT{T}   % Test

\endinput
