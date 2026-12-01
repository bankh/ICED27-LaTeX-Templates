%% iced27.cls
%% Copyright (c) 2026 Hassan Sinan Bank
%% Colorado State University, Fort Collins, CO, USA
%% Contact: sinan.bank@colostate.edu
%%
%% Unofficial LaTeX class reproducing the ICED27 Word template
%% (26th International Conference on Engineering Design, Hamburg 2027,
%%  Proceedings of the Design Society, Volume 7).
%% Not an official Design Society template. The ICED27 logo and header text
%% belong to the conference organisers.
%%
%% Formatting follows the official ICED27 Word template and Instructions for
%% Authors. The matching Word style names are given in comments.
%%
%% Engines:
%%   * XeLaTeX / LuaLaTeX (recommended): uses Times New Roman and
%%     Trebuchet MS when installed, else TeX Gyre Termes and PT Sans.
%%   * pdfLaTeX: uses newtxtext (Times clone) and PT Sans.
%%
%% Class options:
%%   boldcaptions  make the whole caption text bold (Word renders only the
%%                 "Figure 1." / "Table 1." label bold; the style overview
%%                 table in the instructions says "bold")
%%   noheader      omit the first-page "Proceedings of the Design Society"
%%                 header and logo
%%   nobiblatex    do not load biblatex (load your own bibliography setup)
\NeedsTeXFormat{LaTeX2e}[2021/06/01]
\ProvidesClass{iced27}[2026/11/30 v1.0 Unofficial ICED27 paper class]

\newif\if@iced@boldcaptions \@iced@boldcaptionsfalse
\newif\if@iced@header      \@iced@headertrue
\newif\if@iced@biblatex    \@iced@biblatextrue
\DeclareOption{boldcaptions}{\@iced@boldcaptionstrue}
\DeclareOption{noheader}{\@iced@headerfalse}
\DeclareOption{nobiblatex}{\@iced@biblatexfalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass[a4paper,11pt]{article}
\RequirePackage{etoolbox}

%% ---------------------------------------------------------------------
%% Page layout: A4, 25 mm margins (text area 160 x 247 mm), no headers,
%% footers or page numbers (header/footer distance 1.5 cm, first page only)
%% ---------------------------------------------------------------------
\RequirePackage[a4paper,margin=25mm,headheight=0pt,headsep=0pt,
  footskip=0pt]{geometry}
\pagestyle{empty}

%% ---------------------------------------------------------------------
%% Colours used by the template
%% ---------------------------------------------------------------------
\RequirePackage[table]{xcolor}
\definecolor{icedblue}{HTML}{305C89}   % headings, title, box frame
\definecolor{iceddark}{HTML}{2D4B86}   % header text, captions, metadata text
\definecolor{icedfill}{HTML}{F5F5FF}   % metadata placeholder fill

%% ---------------------------------------------------------------------
%% Fonts: Times New Roman (body) and Trebuchet MS (headings/captions)
%% ---------------------------------------------------------------------
\RequirePackage{iftex}
\RequirePackage[fleqn]{amsmath}
\RequirePackage{amssymb}
\ifPDFTeX
  \RequirePackage[T1]{fontenc}
  \RequirePackage{newtxtext}
  \RequirePackage{newtxmath}
  \RequirePackage{PTSans}
  \renewcommand\familydefault{\rmdefault}
  \ClassWarningNoLine{iced27}{pdfLaTeX: using newtx (Times) and PT Sans as
    a substitute for Trebuchet MS. Compile with XeLaTeX or LuaLaTeX to use
    the real Trebuchet MS / Times New Roman fonts}
\else
  \RequirePackage{newtxmath}
  \RequirePackage{fontspec}
  \IfFontExistsTF{Times New Roman}{%
    \setmainfont{Times New Roman}%
  }{\IfFontExistsTF{times.ttf}{%
    \setmainfont{times.ttf}[BoldFont=timesbd.ttf,ItalicFont=timesi.ttf,
      BoldItalicFont=timesbi.ttf]%
  }{%
    \ClassWarningNoLine{iced27}{Times New Roman not found; using TeX Gyre Termes}%
    \setmainfont{TeX Gyre Termes}%
  }}
  \IfFontExistsTF{Trebuchet MS}{%
    \setsansfont{Trebuchet MS}%
  }{\IfFontExistsTF{trebuc.ttf}{%
    \setsansfont{trebuc.ttf}[BoldFont=trebucbd.ttf,ItalicFont=trebucit.ttf,
      BoldItalicFont=trebucbi.ttf]%
  }{%
    \ClassWarningNoLine{iced27}{Trebuchet MS not found; using PT Sans}%
    \setsansfont{PTS55F.ttf}[BoldFont=PTS75F.ttf,ItalicFont=PTS56F.ttf,
      BoldItalicFont=PTS76F.ttf]%
  }}
  % math digits/operators and \mathrm in the main (Times) font
  \begingroup\edef\x{\endgroup
    \noexpand\DeclareSymbolFont{operators}{TU}{\rmdefault}{m}{n}%
    \noexpand\SetSymbolFont{operators}{bold}{TU}{\rmdefault}{b}{n}}\x
\fi
\newcommand\icedsans{\sffamily}

%% Font sizes. Word "single" line spacing = 1.15 x size for Times New Roman
%% and 1.16 x size for Trebuchet MS.
\renewcommand\normalsize{%
  \@setfontsize\normalsize{11}{12.65}%
  \abovedisplayskip 6pt \belowdisplayskip 6pt
  \abovedisplayshortskip 6pt \belowdisplayshortskip 6pt
  \let\@listi\@listI}
\renewcommand\small{\@setfontsize\small{10}{11.5}}
\renewcommand\footnotesize{\@setfontsize\footnotesize{10}{11.5}}
\normalsize
\setlength\topskip{11pt}

%% Normal: justified, single line, no spacing, no indentation
\setlength\parindent{0pt}
\setlength\parskip{0pt}
\RequirePackage{microtype}

%% ---------------------------------------------------------------------
%% Headings (Heading1-3 numbered "1.", "1.1.", "1.1.1."; Heading 4+ not allowed)
%%  Heading1: Trebuchet MS bold 14 pt, 12 pt before, 3 pt after
%%  Heading2: Trebuchet MS bold 12 pt, 12 pt before, 3 pt after
%%  Heading3: Trebuchet MS italic 11 pt, 12 pt before, 3 pt after
%%  Unnumbered heading (\section*): as Heading2 without number
%% Number tab stops: 0.635 cm, 1.0 cm, 1.25 cm
%% ---------------------------------------------------------------------
\RequirePackage[explicit]{titlesec}
\setcounter{secnumdepth}{3}
\renewcommand\thesection{\arabic{section}}
\renewcommand\thesubsection{\thesection.\arabic{subsection}}
\renewcommand\thesubsubsection{\thesubsection.\arabic{subsubsection}}
% number box: at least #1 wide, else natural width + gap (Word moves to the
% next tab stop)
\newlength\iced@numwd
\newcommand\iced@num[2]{%
  \settowidth\iced@numwd{#2\hspace{0.25em}}%
  \ifdim\iced@numwd<#1\relax \setlength\iced@numwd{#1}\fi
  \makebox[\iced@numwd][l]{#2}}
\titleformat{\section}[hang]
  {\icedsans\bfseries\fontsize{14}{16.25}\selectfont\color{icedblue}\raggedright}
  {\iced@num{0.635cm}{\thesection.}}{0pt}{#1}
\titleformat{name=\section,numberless}[hang]
  {\icedsans\bfseries\fontsize{12}{13.95}\selectfont\color{icedblue}\raggedright}
  {}{0pt}{#1}
\titleformat{\subsection}[hang]
  {\icedsans\bfseries\fontsize{12}{13.95}\selectfont\color{icedblue}\raggedright}
  {\iced@num{1.0cm}{\thesubsection.}}{0pt}{#1}
\titleformat{\subsubsection}[hang]
  {\icedsans\itshape\fontsize{11}{12.8}\selectfont\color{icedblue}\raggedright}
  {\iced@num{1.25cm}{\thesubsubsection.}}{0pt}{#1}
\titlespacing*{\section}{0pt}{12pt}{3pt}
\titlespacing*{name=\section,numberless}{0pt}{12pt}{3pt}
\titlespacing*{\subsection}{0pt}{12pt}{3pt}
\titlespacing*{\subsubsection}{0pt}{12pt}{3pt}
\renewcommand\paragraph{\ClassError{iced27}{Heading levels four or lower
  are not allowed}{Use \string\section, \string\subsection\space or
  \string\subsubsection.}}

%% ---------------------------------------------------------------------
%% Title + metadata placeholder + first-page header
%%  Title: Trebuchet MS bold 18 pt, left, 80 pt before, 24 pt after.
%%  Metadata placeholder: 8.5 cm high box, fill F5F5FF, 2.25 pt top and
%%  bottom rules. Do not edit; the organisers fill it with authors,
%%  affiliations, abstract and keywords during typesetting.
%% ---------------------------------------------------------------------
\newlength\iced@boxht
\setlength\iced@boxht{8.5cm}
\newcommand\iced@metadatabox{%
  \par\nointerlineskip
  \vbox{\offinterlineskip
    \hsize\textwidth
    {\color{icedblue}\hrule height 2.25pt}%
    \hbox{\fboxsep\z@\colorbox{icedfill}{%
      \parbox[c][\dimexpr\iced@boxht-4.5pt\relax][c]{\textwidth}{%
        \centering\icedsans\fontsize{11}{12.8}\selectfont\color{iceddark}%
        Metadata placeholder\\
        (please do not edit or delete)\par}}}%
    {\color{icedblue}\hrule height 2.25pt}}%
  \par}

\newcommand\iced@header{%
  \AddToHookNext{shipout/foreground}{%
    \put(\dimexpr\paperwidth-25mm-23.8mm\relax,-34.5mm){%
      \includegraphics[width=23.8mm,height=20mm]{iced27-logo}}%
    \put(25mm,\dimexpr-15mm-9.39pt\relax){%
      \parbox[t]{120mm}{\leavevmode\raggedright\icedsans
        \fontsize{10}{11.61}\selectfont\color{iceddark}%
        \textbf{Proceedings of the Design Society, Volume~7: ICED27}\\
        https://doi.org/10.1017/pds...}}}}

\renewcommand\maketitle{%
  \thispagestyle{empty}%
  \if@iced@header\iced@header\fi
  \vspace*{\dimexpr80pt-\topskip\relax}\nointerlineskip
  {\raggedright\icedsans\bfseries\fontsize{18}{20.9}\selectfont
    \color{icedblue}%
    \rule[-4pt]{0pt}{20.9pt}\@title\par}%
  \nointerlineskip\vskip24pt
  \iced@metadatabox
  \global\let\maketitle\relax}
\renewcommand\@title{Enter paper title here}
% Authors, affiliations, abstract and keywords are NOT printed: they are
% entered in ConfTool and inserted by the organisers.
\renewcommand\author[1]{\ClassWarning{iced27}{\string\author\space is
  ignored: do not insert author details in the paper}}
\renewenvironment{abstract}{\ClassWarning{iced27}{The abstract is entered in
  ConfTool, not in the paper}\setbox\z@\vbox\bgroup}{\egroup}

%% ---------------------------------------------------------------------
%% Lists (Bulleted list / Numbered list / Lettered list)
%%  Times 11 pt, justified, 3 pt before and after the list, no space
%%  between items, label at 0.63 cm, text at 1.27 cm; deeper levels
%%  add 0.63 cm.
%% ---------------------------------------------------------------------
\RequirePackage{enumitem}
\setlist{topsep=3pt,partopsep=0pt,parsep=0pt,itemsep=0pt,
  labelsep=0pt,align=left}
\setlist[1]{leftmargin=1.27cm,labelindent=0.63cm,labelwidth=0.64cm}
\setlist[2,3]{leftmargin=0.63cm,labelindent=0pt,labelwidth=0.63cm,
  topsep=0pt}
\setlist[itemize,1]{label=\textbullet}
\setlist[itemize,2]{label={\texttt{o}}}
\setlist[itemize,3]{label={\raisebox{0.15ex}{\scalebox{0.6}{$\blacksquare$}}}}
\setlist[enumerate,1]{label=\arabic*.}
\setlist[enumerate,2]{label=\alph*.}
\setlist[enumerate,3]{label=\textbullet}
\newlist{letteredlist}{enumerate}{3}
\setlist[letteredlist,1]{label=\alph*),leftmargin=1.27cm,labelindent=0.63cm,
  labelwidth=0.64cm}
\setlist[letteredlist,2]{label=\arabic*),leftmargin=0.63cm,labelwidth=0.63cm,
  topsep=0pt}
\setlist[letteredlist,3]{label=\textbullet,leftmargin=0.63cm,
  labelwidth=0.63cm,topsep=0pt}

%% ---------------------------------------------------------------------
%% Figures and tables
%%  Figure: centred, 9 pt before.
%%  Figure caption (below): Trebuchet 10 pt, centred, 6 pt before, 9 pt after.
%%  Table caption (above): Trebuchet 10 pt, centred, 9 pt before, 6 pt after.
%%  "Figure 1." / "Table 1." labels are bold. Captions must not end in a
%%  full stop.
%%  Tables: centred, Times 10 pt, horizontal 0.5 pt rules on top, bottom and
%%  between all rows, no vertical rules, header row bold, cell padding
%%  0.1 cm left/right and 1 pt top/bottom. One blank line between a table and
%%  following text.
%% ---------------------------------------------------------------------
\RequirePackage{graphicx}
\RequirePackage{caption}
\DeclareCaptionFont{icedcap}{\icedsans\fontsize{10}{11.61}\selectfont
  \color{iceddark}}
\DeclareCaptionLabelFormat{icedlabel}{#1~#2.}
\DeclareCaptionLabelSeparator{icedtab}{\hspace{0.6cm}}
\captionsetup{font=icedcap,labelfont=bf,labelformat=icedlabel,labelsep=icedtab,
  justification=centering,singlelinecheck=false}
\if@iced@boldcaptions\captionsetup{textfont=bf}\fi
\captionsetup[figure]{position=below,skip=6pt}
\captionsetup[table]{position=above,skip=6pt}
\renewcommand\figurename{Figure}
\renewcommand\tablename{Table}

\setlength\intextsep{9pt plus 2pt minus 2pt}
\setlength\textfloatsep{12.65pt plus 2pt minus 2pt}
\setlength\floatsep{12.65pt plus 2pt minus 2pt}
% Figures and tables are centred on the page. \centering must go inside the
% float box (\@floatboxreset), because \@parboxrestore resets alignment.
\g@addto@macro\@floatboxreset{\centering}
\AtBeginEnvironment{table}{\small\renewcommand\arraystretch{1.17}}
\setlength\arrayrulewidth{0.5pt}
\setlength\tabcolsep{0.1cm}

%% ---------------------------------------------------------------------
%% Equations: left aligned at 1.27 cm, number "(1)" at the right margin,
%% Times 10 pt, 6 pt before and after
%% ---------------------------------------------------------------------
\setlength\mathindent{1.27cm}
\AtBeginDocument{%
  \everydisplay\expandafter{\the\everydisplay
    \fontsize{10}{11.5}\selectfont\check@mathfonts}}

%% ---------------------------------------------------------------------
%% Quote: Times italic 11 pt, 1.27 cm left and right indent, left aligned,
%% 6 pt before and after; must be inside quotation marks
%% ---------------------------------------------------------------------
\renewenvironment{quote}
  {\list{}{\leftmargin1.27cm\rightmargin1.27cm\topsep6pt\partopsep0pt
    \parsep0pt\listparindent0pt}\item\relax\raggedright\itshape}
  {\endlist}
\let\quotation\quote \let\endquotation\endquote

%% ---------------------------------------------------------------------
%% Footnotes (avoid them): Times 10 pt, justified
%% ---------------------------------------------------------------------
\renewcommand\footnoterule{\kern-3pt\hrule width 0.33\columnwidth\kern2.6pt}

%% ---------------------------------------------------------------------
%% References: APA 7th edition (biblatex-apa + biber)
%%  References style: Times 10 pt, justified, 0.63 cm hanging indent,
%%  no spacing; heading in Unnumbered heading style.
%% ---------------------------------------------------------------------
\if@iced@biblatex
  \RequirePackage{csquotes}
  \RequirePackage[style=apa,backend=biber]{biblatex}
  \renewcommand*\bibfont{\small}
  \setlength\bibhang{0.63cm}
  \setlength\bibitemsep{0pt}
  \setlength\bibparsep{0pt}
  \defbibheading{bibliography}[References]{\section*{#1}}
\fi

%% ---------------------------------------------------------------------
%% Hyperlinks: clickable but printed in black like the Word template text
%% ---------------------------------------------------------------------
\RequirePackage{url}
\urlstyle{same}
\AtEndPreamble{%
  \RequirePackage[colorlinks=true,linkcolor=black,citecolor=black,
    urlcolor=black,pdfborder={0 0 0}]{hyperref}%
  \urlstyle{same}}

%% Appendices: unnumbered headings labelled "Appendix A", "Appendix B", ...
\newcommand\appendixsection[1]{\section*{Appendix #1}}

%% Character styles: Strong = \textbf, Emphasis = \emph / \textit,
%% Intense Emphasis = \textbf{\textit{...}}, Subscript = \textsubscript,
%% Superscript = \textsuperscript
\newcommand\intenseemph[1]{\textbf{\textit{#1}}}

\endinput
