%% dodacqdoc.cls — DoW acquisition deliverable document class
%% Part of acq-latex-templates. Format/outline support only; content requirements
%% are owned by the current DoWI/DoWM issuances and AAF guidebooks.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{dodacqdoc}[2026/08/14 v0.1 DoW acquisition deliverable class]

%% ---------------------------------------------------------------- options ---
\newif\ifdod@cui        \dod@cuifalse
\newif\ifdod@final      \dod@finalfalse   % final = hide guidance blocks
\newcommand\dod@pathway{Adaptive Acquisition Framework}
\DeclareOption{mca}{\renewcommand\dod@pathway{Major Capability Acquisition}}
\DeclareOption{mta}{\renewcommand\dod@pathway{Middle Tier of Acquisition}}
\DeclareOption{uca}{\renewcommand\dod@pathway{Urgent Capability Acquisition}}
\DeclareOption{swp}{\renewcommand\dod@pathway{Software Acquisition}}
\DeclareOption{dbs}{\renewcommand\dod@pathway{Defense Business Systems}}
\DeclareOption{services}{\renewcommand\dod@pathway{Acquisition of Services}}
\DeclareOption{hybrid}{\renewcommand\dod@pathway{Hybrid Pathway}}
\DeclareOption{cui}{\dod@cuitrue}
\DeclareOption{final}{\dod@finaltrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass[12pt,letterpaper]{article}

%% --------------------------------------------------------------- packages ---
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage{newtxtext,newtxmath}
\RequirePackage[margin=1in,headheight=16pt,includehead,includefoot]{geometry}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{array,booktabs,longtable,tabularx}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\RequirePackage{setspace}
\RequirePackage{environ}
\RequirePackage{parskip}
\RequirePackage[hidelinks,pdfusetitle]{hyperref}

%% ---------------------------------------------------------------- colors ----
\definecolor{dodblue}{RGB}{0,48,99}
\definecolor{dodgold}{RGB}{173,135,44}
\definecolor{guidegray}{RGB}{88,88,88}
\definecolor{cuipurple}{RGB}{80,43,124}   % CUI banner color per marking convention
\definecolor{risklow}{RGB}{146,208,80}
\definecolor{riskmod}{RGB}{255,255,0}
\definecolor{riskhigh}{RGB}{255,192,0}
\definecolor{risksevere}{RGB}{255,0,0}

%% -------------------------------------------------------------- metadata ----
%% All fields have visible placeholder defaults so a fresh template compiles.
\newcommand\dod@def[2]{\expandafter\def\csname dod@#1\endcsname{#2}}
\newcommand\dod@set[1]{\expandafter\def\csname dod@#1\endcsname}
\dod@def{progname}{[PROGRAM NAME]}
\dod@def{progacr}{[ACRONYM]}
\dod@def{doctitle}{[DOCUMENT TITLE]}
\dod@def{docshort}{}                    % short id for footer, e.g. "GW-PPP"
\dod@def{docversion}{0.1 (Draft)}
\dod@def{docdate}{\today}
\dod@def{acat}{}                        % e.g. "ACAT II"
\dod@def{milestone}{}                   % e.g. "Milestone B"
\dod@def{pm}{[Program Manager]}
\dod@def{peo}{[Program Executive Office]}
\dod@def{component}{[DoW Component]}
\dod@def{preparedby}{[Preparing Organization]}
\dod@def{poc}{[POC name, office, email, phone]}

\newcommand\ProgramName[1]{\dod@set{progname}{#1}}
\newcommand\ProgramAcronym[1]{\dod@set{progacr}{#1}}
\newcommand\DocTitle[1]{\dod@set{doctitle}{#1}\title{#1}}
\newcommand\DocShortName[1]{\dod@set{docshort}{#1}}
\newcommand\DocVersion[1]{\dod@set{docversion}{#1}}
\newcommand\DocDate[1]{\dod@set{docdate}{#1}\date{#1}}
\newcommand\ACAT[1]{\dod@set{acat}{#1}}
\newcommand\Milestone[1]{\dod@set{milestone}{#1}}
\newcommand\PM[1]{\dod@set{pm}{#1}}
\newcommand\PEO[1]{\dod@set{peo}{#1}}
\newcommand\Component[1]{\dod@set{component}{#1}}
\newcommand\PreparedBy[1]{\dod@set{preparedby}{#1}}
\newcommand\POC[1]{\dod@set{poc}{#1}}
\newcommand\Pathway[1]{\renewcommand\dod@pathway{#1}}

%% ------------------------------------------------- distribution statement ---
%% \DistributionDetails{reason}{date}{controlling office} then
%% \DistributionStatement{A|B|C|D|E|F}. Statement A needs no details.
\dod@def{distreason}{[fill-in reason]}
\dod@def{distdate}{[determination date]}
\dod@def{distoffice}{[controlling DoW office]}
\newcommand\DistributionDetails[3]{%
  \dod@set{distreason}{#1}\dod@set{distdate}{#2}\dod@set{distoffice}{#3}}
\dod@def{diststmt}{DISTRIBUTION STATEMENT A. Approved for public release;
  distribution is unlimited.}
\newcommand\DistributionStatement[1]{\dod@set{diststmt}{%
  \csname dod@dist#1\endcsname}}
\newcommand\dod@distA{DISTRIBUTION STATEMENT A. Approved for public release;
  distribution is unlimited.}
\newcommand\dod@distB{DISTRIBUTION STATEMENT B. Distribution authorized to
  U.S.\ Government agencies only (\dod@distreason) (\dod@distdate). Other requests
  for this document shall be referred to \dod@distoffice.}
\newcommand\dod@distC{DISTRIBUTION STATEMENT C. Distribution authorized to
  U.S.\ Government agencies and their contractors (\dod@distreason)
  (\dod@distdate). Other requests for this document shall be referred to
  \dod@distoffice.}
\newcommand\dod@distD{DISTRIBUTION STATEMENT D. Distribution authorized to the
  Department of War and U.S.\ DoW contractors only (\dod@distreason)
  (\dod@distdate). Other requests for this document shall be referred to
  \dod@distoffice.}
\newcommand\dod@distE{DISTRIBUTION STATEMENT E. Distribution authorized to DoW
  Components only (\dod@distreason) (\dod@distdate). Other requests for this
  document shall be referred to \dod@distoffice.}
\newcommand\dod@distF{DISTRIBUTION STATEMENT F. Further dissemination only as
  directed by \dod@distoffice\ (\dod@distdate) or higher DoW authority.}

%% ------------------------------------------------------------ CUI support ---
%% With class option [cui]: banner marking on every page + designation block
%% on the cover per DoWI 5200.48. Author remains responsible for markings.
\dod@def{cuicategory}{CTI}
\dod@def{cuidissem}{FEDCON}
\dod@def{cuicontrolledby}{[Controlled-by office]}
\newcommand\CUICategory[1]{\dod@set{cuicategory}{#1}}
\newcommand\CUIDissem[1]{\dod@set{cuidissem}{#1}}
\newcommand\CUIControlledBy[1]{\dod@set{cuicontrolledby}{#1}}
\newcommand\dod@banner{\ifdod@cui\textbf{\color{cuipurple}CUI}\fi}
%% Portion marking: \pmark{CUI}{text} -> (CUI) text ; \umark{text} -> (U) text
\newcommand\pmark[2]{(#1)~#2}
\newcommand\umark[1]{(U)~#1}

%% --------------------------------------------------------- header / footer --
\fancypagestyle{dodacq}{%
  \fancyhf{}%
  \fancyhead[C]{\dod@banner}%
  \fancyfoot[C]{\dod@banner}%
  \fancyfoot[L]{\footnotesize\ifx\dod@docshort\@empty\dod@progacr\else\dod@docshort\fi{} v\dod@docversion}%
  \fancyfoot[R]{\footnotesize Page \thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}}
\pagestyle{dodacq}

%% -------------------------------------------------------------- title page --
\dod@def{logo}{}
\newcommand\ProgramLogo[1]{\dod@set{logo}{#1}}
\newcommand\maketitlepage{%
  \begin{titlepage}%
    \thispagestyle{dodacq}%
    \centering
    \vspace*{0.1in}
    \ifx\dod@logo\@empty
      {\color{dodblue}\rule{1in}{1in}}\par\smallskip
      {\footnotesize [program or component seal]}\par
    \else
      \includegraphics[height=1in]{\dod@logo}\par
    \fi
    \vspace{0.3in}
    {\color{dodblue}\LARGE\bfseries \dod@doctitle\par}
    \vspace{0.2in}
    {\Large for the\par\medskip \dod@progname\ (\dod@progacr)\par}
    \vspace{0.15in}
    {\large \dod@pathway
      \ifx\dod@acat\@empty\else\ \textbullet\ \dod@acat\fi
      \ifx\dod@milestone\@empty\else\ \textbullet\ \dod@milestone\fi\par}
    \vspace{0.25in}
    {\large Version \dod@docversion\ \textbullet\ \dod@docdate\par}
    \vspace{0.25in}
    \begin{tabular}{@{}ll@{}}
      \textbf{Program Manager:} & \dod@pm\\
      \textbf{Program Executive Office:} & \dod@peo\\
      \textbf{DoW Component:} & \dod@component\\
      \textbf{Prepared by:} & \dod@preparedby\\
      \textbf{Point of Contact:} & \dod@poc\\
    \end{tabular}
    \vfill
    \fbox{\parbox{0.92\textwidth}{\footnotesize\centering \dod@diststmt}}\par
    \ifdod@cui
      \medskip
      \fbox{\parbox{0.92\textwidth}{\footnotesize
        \textbf{Controlled by:} \dod@cuicontrolledby\\
        \textbf{CUI Category:} \dod@cuicategory\qquad
        \textbf{Distribution/Dissemination Control:} \dod@cuidissem\\
        \textbf{POC:} \dod@poc}}\par
    \fi
  \end{titlepage}}

%% ---------------------------------------------------------- signature page --
\newcommand\dod@sigs{}
\newcommand\AddSignature[3]{% {Name}{Title}{Organization}
  \g@addto@macro\dod@sigs{\dod@sigblock{#1}{#2}{#3}}}
\newcommand\dod@sigblock[3]{%
  \par\vspace{0.55in}%
  \noindent\begin{tabular}{@{}p{3.6in}p{2in}@{}}
    \rule{3.2in}{0.4pt} & \rule{1.8in}{0.4pt}\\\relax
    #1 & Date\\\relax
    #2\ifx\relax#3\relax\else, #3\fi &\\
  \end{tabular}\par}
\newcommand\makesignaturepage{%
  \clearpage
  \section*{Coordination / Approval}
  \addcontentsline{toc}{section}{Coordination / Approval}
  Submitted for coordination and approval in accordance with the governing
  policy for this document.\par
  \dod@sigs
  \clearpage}

%% -------------------------------------------------------- record of changes -
\newcommand\dod@changes{}
\newcommand\ChangeRecord[4]{% {version}{date}{description}{author}
  \g@addto@macro\dod@changes{#1 & #2 & #3 & #4\\\hline}}
\newcommand\makerecordofchanges{%
  \section*{Record of Changes}
  \addcontentsline{toc}{section}{Record of Changes}
  \begin{longtable}{|p{0.7in}|p{1.1in}|p{2.8in}|p{1.15in}|}
    \hline
    \textbf{Version} & \textbf{Date} & \textbf{Description} & \textbf{Author}\\
    \hline\endhead
    \dod@changes
  \end{longtable}}

%% ------------------------------------------------------------ guidance box --
%% Authoring guidance visible in drafts; hidden with class option [final].
\NewEnviron{guidance}[1][Guidance]{%
  \ifdod@final\else
    \par\medskip\noindent
    \fcolorbox{guidegray}{gray!8}{\parbox{0.95\linewidth}{%
      \small\color{guidegray}\textbf{#1:} \itshape\BODY}}\par\medskip
  \fi}

%% -------------------------------------------------------------- acronyms ----
%% Usage:  \begin{acronymtable} \input{dodacronyms} \acro{XYZ}{...} \end{acronymtable}
\newcommand\acro[2]{#1 & #2\\\relax}
\newenvironment{acronymtable}{%
  \section*{Acronyms and Abbreviations}
  \addcontentsline{toc}{section}{Acronyms and Abbreviations}
  \begin{longtable}{@{}p{1.3in}p{4.8in}@{}}
    \textbf{Acronym} & \textbf{Definition}\\\midrule\endhead}%
  {\end{longtable}}

%% ------------------------------------------------------------- references ---
%% Lightweight manual reference list (biblatex optional; see docs/usage.md).
\newenvironment{referencelist}{%
  \section*{References}
  \addcontentsline{toc}{section}{References}
  \begin{enumerate}[label={[\arabic*]},leftmargin=*,itemsep=2pt]}%
  {\end{enumerate}}

%% ------------------------------------------------------------- risk cells ---
%% Colored cells for 5x5 risk matrices: \riskL{...} \riskM{...} \riskH{...} \riskS{...}
\RequirePackage{colortbl}
\newcommand\riskL[1]{\cellcolor{risklow}#1}
\newcommand\riskM[1]{\cellcolor{riskmod}#1}
\newcommand\riskH[1]{\cellcolor{riskhigh}#1}
\newcommand\riskS[1]{\cellcolor{risksevere}\color{white}#1}

%% ------------------------------------------------------------- sectioning ---
\setcounter{secnumdepth}{4}
\setcounter{tocdepth}{3}
\renewcommand\thesection{\arabic{section}}
\renewcommand\thesubsection{\thesection.\arabic{subsection}}
\newcommand\dod@frontmatterdone{}
\newcommand\startmainmatter{\clearpage\setcounter{page}{1}%
  \renewcommand\thepage{\arabic{page}}}
\newcommand\startfrontmatter{\clearpage\setcounter{page}{1}%
  \renewcommand\thepage{\roman{page}}}

\endinput
