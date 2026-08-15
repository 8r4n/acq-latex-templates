%% dodacqmemo.cls — official memorandum format for acquisition decision memos,
%% waivers, designation memos, D&Fs, charters, and MOAs/MOUs.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{dodacqmemo}[2026/08/14 v0.1 DoW acquisition memorandum class]

\newif\ifdodm@cui \dodm@cuifalse
\DeclareOption{cui}{\dodm@cuitrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[12pt,letterpaper]{article}

\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage{newtxtext,newtxmath}
\RequirePackage[margin=1in,headheight=16pt,includehead,includefoot]{geometry}
\RequirePackage{xcolor}
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\RequirePackage{enumitem}
\RequirePackage{parskip}
\RequirePackage[hidelinks]{hyperref}

\definecolor{cuipurple}{RGB}{80,43,124}
\newcommand\dodm@banner{\ifdodm@cui\textbf{\color{cuipurple}CUI}\fi}
\fancypagestyle{dodmemo}{%
  \fancyhf{}%
  \fancyhead[C]{\dodm@banner}%
  \fancyfoot[C]{\dodm@banner}%
  \fancyfoot[R]{\footnotesize\thepage}%
  \renewcommand{\headrulewidth}{0pt}\renewcommand{\footrulewidth}{0pt}}
\pagestyle{dodmemo}

%% -------------------------------------------------------------- metadata ----
\def\dodm@letterheadA{DEPARTMENT OF WAR}
\def\dodm@letterheadB{[COMPONENT / ORGANIZATION]}
\def\dodm@letterheadC{[ADDRESS LINE]}
\def\dodm@date{\today}
\def\dodm@for{[ADDRESSEE(S)]}
\def\dodm@thru{}
\def\dodm@from{}
\def\dodm@subject{[SUBJECT]}
\def\dodm@refs{}
\newcommand\Letterhead[3]{\def\dodm@letterheadA{#1}\def\dodm@letterheadB{#2}%
  \def\dodm@letterheadC{#3}}
\newcommand\MemoDate[1]{\def\dodm@date{#1}}
\newcommand\MemoFor[1]{\def\dodm@for{#1}}
\newcommand\MemoThru[1]{\def\dodm@thru{#1}}
\newcommand\MemoFrom[1]{\def\dodm@from{#1}}
\newcommand\MemoSubject[1]{\def\dodm@subject{#1}}
\newcommand\MemoRefs[1]{\def\dodm@refs{#1}}

\newcommand\makememoheader{%
  \begin{center}
    {\bfseries\dodm@letterheadA\\ \dodm@letterheadB\\}
    {\footnotesize\dodm@letterheadC\\}
  \end{center}
  \vspace{0.2in}
  \hfill\dodm@date\par\bigskip
  \noindent MEMORANDUM FOR \dodm@for\par
  \ifx\dodm@thru\@empty\else\noindent THROUGH: \dodm@thru\par\fi
  \ifx\dodm@from\@empty\else\noindent FROM: \dodm@from\par\fi
  \bigskip
  \noindent SUBJECT: \dodm@subject\par
  \ifx\dodm@refs\@empty\else\bigskip\noindent References: \dodm@refs\par\fi
  \bigskip}

%% Numbered memo paragraphs
\newcounter{memopar}
\newcommand\mpar{\stepcounter{memopar}\par\noindent\arabic{memopar}.~~}

%% Signature block (right-aligned, standard 4.5in offset)
\newcommand\SignatureBlock[2]{% {Name}{Title lines separated by \\}
  \par\vspace{0.6in}
  \noindent\hspace{3.2in}\parbox{3in}{#1\\\relax #2}\par}

\newcommand\Attachments[1]{\par\bigskip\noindent Attachments:\par
  \noindent\begin{minipage}{5in}#1\end{minipage}\par}
\newcommand\CopyTo[1]{\par\bigskip\noindent cc:\par
  \noindent\begin{minipage}{5in}#1\end{minipage}\par}

%% CUI designation block for first page (required when marked CUI)
\newcommand\CUIBlock[3]{% {controlled by}{category}{dissemination}
  \vfill\noindent\fbox{\parbox{0.92\textwidth}{\small
    \textbf{Controlled by:} #1\\
    \textbf{CUI Category:} #2\qquad \textbf{Distribution/Dissemination:} #3}}\par}

\endinput
