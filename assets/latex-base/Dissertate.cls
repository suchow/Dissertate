% -------------------------------------------------------------------
%  @LaTeX-class-file{
%     filename        = "Dissertate.cls",
%     version         = "2.0",
%     date            = "25 March 2014",
%     codetable       = "ISO/ASCII",
%     keywords        = "LaTeX, Dissertate",
%     supported       = "Send email to suchow@post.harvard.edu.",
%     docstring       = "Class for a dissertation."
% --------------------------------------------------------------------

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{Dissertate}[2014/03/25 v2.0 Dissertate Class]

%
% Options
%
\RequirePackage{etoolbox}

% Paper size (US Letter by default).
\newtoggle{DissertateAfour}
\DeclareOption{a4paper}{\toggletrue{DissertateAfour}}
\DeclareOption{letterpaper}{\togglefalse{DissertateAfour}}
\DeclareOption{dpaperafour}{\toggletrue{DissertateAfour}}
\DeclareOption{dpaperletter}{\togglefalse{DissertateAfour}}

% Colophon controls may be changed in frontmatter/personalize.tex.
\newtoggle{DissertateColophon}
\toggletrue{DissertateColophon}
\newtoggle{DissertateColophonImage}
\toggletrue{DissertateColophonImage}
\newcommand{\dissertatebodyfont}{EB Garamond}
\newcommand{\dissertatedocumentname}{dissertation}
\newcommand{\dissertatecolophonopening}[2]{%
    \lettrine[lines=3,slope=-2pt,nindent=-4pt]{\textcolor{SchoolColor}{#1}}{#2}%
}
\newcommand{\dissertatecolophon}{%
    \iftoggle{DissertateColophon}{\input{endmatter/colophon}\clearpage}{}%
}

% Line spacing: dsingle/ddouble
%   Whether to use single- or doublespacing.
\newtoggle{DissertateSingleSpace}
\togglefalse{DissertateSingleSpace}
\DeclareOption{dsingle}{
    \toggletrue{DissertateSingleSpace}
    \ClassWarning{Dissertate}{Single-spaced mode on.}
}
\DeclareOption{ddouble}{\togglefalse{DissertateSingleSpace}}

\ProcessOptions\relax

\iftoggle{DissertateAfour}
    {\LoadClass[12pt, oneside, a4paper]{book}}
    {\LoadClass[12pt, oneside, letterpaper]{book}}

% Line Spacing
%   Define two line spacings: one for the body, and one that is more compressed.
\iftoggle{DissertateSingleSpace}{
    \newcommand{\dnormalspacing}{1.2}
    \newcommand{\dcompressedspacing}{1.0}
}{
    \newcommand{\dnormalspacing}{2.0}
    \newcommand{\dcompressedspacing}{1.2}
}

% Block quote with compressed spacing
\let\oldquote\quote
\let\endoldquote\endquote
\renewenvironment{quote}
    {\begin{spacing}{\dcompressedspacing}\oldquote}
    {\endoldquote\end{spacing}}

% Itemize with compressed spacing
\let\olditemize\itemize
\let\endolditemize\enditemize
\renewenvironment{itemize}
    {\begin{spacing}{\dcompressedspacing}\olditemize}
    {\endolditemize\end{spacing}}

% Enumerate with compressed spacing
\let\oldenumerate\enumerate
\let\endoldenumerate\endenumerate
\renewenvironment{enumerate}
    {\begin{spacing}{\dcompressedspacing}\oldenumerate}
    {\endoldenumerate\end{spacing}}

% Text layout.
\RequirePackage[width=5.75in]{geometry}
\usepackage{ragged2e}
\RaggedRight
\RequirePackage{graphicx}
% metalogo may load fontspec before mathspec requests its no-math option.
\PassOptionsToPackage{no-math}{fontspec}
\RequirePackage{metalogo}
\usepackage{fixltx2e}
\parindent 12pt
\RequirePackage{lettrine}
\RequirePackage{setspace}
\RequirePackage{verbatim}

% Fonts.
\RequirePackage{color}
\RequirePackage{xcolor}
\usepackage{hyperref}
\RequirePackage{url}
\RequirePackage{amssymb}
\RequirePackage{amsmath}
\let\dissertate@RequirePackage\RequirePackage
\RequirePackage{mathspec}
% amsmath is already loaded; allow later packages to request it again.
\let\RequirePackage\dissertate@RequirePackage
\let\usepackage\RequirePackage
\setmathsfont(Digits,Latin,Greek)[Path={fonts/EB Garamond/},ItalicFont=EBGaramond12-Italic.otf,Numbers={Proportional}]{EBGaramond12-Regular.otf}
\setmathrm[Path={fonts/EB Garamond/},ItalicFont=EBGaramond12-Italic.otf]{EBGaramond12-Regular.otf}
\AtBeginEnvironment{tabular}{\addfontfeature{RawFeature=+tnum}}
% Permit an emergency line-breaking pass before ordinary text overruns its width.
\setlength{\emergencystretch}{2em}
% Keep a paragraph's final line with at least one preceding line.
\widowpenalty=10000
\displaywidowpenalty=10000
\clubpenalty=10000
% Section headings restore this saved value after their first paragraph.
\@clubpenalty=\clubpenalty
\setromanfont[Path={fonts/EB Garamond/}, ItalicFont=EBGaramond12-Italic.otf, BoldFont=EBGaramond-Bold.ttf, BoldItalicFont=EBGaramond-BoldItalic.ttf, Numbers=OldStyle, Ligatures={Common, TeX}, Scale=1.0]{EBGaramond12-Regular.otf}
\newfontfamily{\smallcaps}[Path={fonts/EB Garamond/}, ItalicFont=EBGaramond12-Italic.otf, BoldFont=EBGaramond-Bold.ttf, BoldItalicFont=EBGaramond-BoldItalic.ttf, RawFeature={+c2sc,+smcp}]{EBGaramond12-Regular.otf}
\setsansfont[Path={fonts/Lato/}, Scale=MatchLowercase, BoldFont=Lato-Bol.ttf, ItalicFont=Lato-RegIta.ttf, BoldItalicFont=Lato-BolIta.ttf]{Lato-Reg.ttf}
\setmonofont[Path={fonts/Source Code Pro/}, Scale=MatchLowercase, BoldFont=SourceCodePro-Bold.ttf]{SourceCodePro-Regular.ttf}
\RequirePackage[labelfont={bf,sf,footnotesize,singlespacing},
                textfont={sf,footnotesize,singlespacing},
                justification=justified,
                singlelinecheck=false,
                margin=0pt,
                figurewithin=chapter,
                tablewithin=chapter]{caption}
\renewcommand{\thefootnote}{\fnsymbol{footnote}}
\RequirePackage{microtype}


% Headings and headers.
\RequirePackage{fancyhdr}
\RequirePackage[tiny, md, sc]{titlesec}
\setlength{\headheight}{15pt}
\pagestyle{plain}
\RequirePackage{titling}

% Front matter.
\setcounter{tocdepth}{1}
\usepackage[titles]{tocloft}
\usepackage[titletoc]{appendix}
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftchapfont}{\normalsize \scshape}
\renewcommand\listfigurename{Listing of figures}
\renewcommand\listtablename{Listing of tables}

% Endmatter
\renewcommand{\setthesection}{\arabic{chapter}.A\arabic{section}}

% References.
\renewcommand\bibname{References}
\RequirePackage[super,comma,numbers]{natbib}
\renewcommand{\bibnumfmt}[1]{[#1]}
\RequirePackage{quotchap}
% TU/lmr selects Latin Modern Roman 17 at display sizes (tulmr.fd).
% Name the original tall, light numeral explicitly; body figures stay oldstyle.
\renewcommand{\chapnumfont}{\microtypesetup{protrusion=false}\usefont{TU}{lmr}{m}{n}\fontsize{100}{130}\selectfont\color{chaptergrey}}
% Compact school headings reserve no space for quotchap's overlaid epigraph.
% Print pending epigraphs in normal flow after those headings instead.
\newcommand{\dissertateprintchapterquote}{%
  \ifx\@printcites\relax
  \else
    \par\nobreak
    \hbox to\textwidth{\hfil\copy\@quotebox}%
    \global\setbox\@quotebox\box\voidb@x
    \global\let\@printcites\relax
    \nobreak\vskip24pt
  \fi
}
\newcommand{\dissertateflowchapterquotes}{%
  \renewcommand*{\@iprintcites}{}%
  \apptocmd{\@makechapterhead}{\dissertateprintchapterquote}
    {}{\ClassError{Dissertate}{Cannot append chapter quote}{}}%
  \apptocmd{\@makeschapterhead}{\dissertateprintchapterquote}
    {}{\ClassError{Dissertate}{Cannot append starred chapter quote}{}}%
}

\renewcommand*{\chapterheadstartvskip}{\vspace*{-0.5\baselineskip}}
\renewcommand*{\chapterheadendvskip}{\vspace{1.3\baselineskip}}

% An environment for paragraph-style section.
\providecommand\newthought[1]{%
   \addvspace{1.0\baselineskip plus 0.5ex minus 0.2ex}%
   \noindent\textsc{#1}%
}

% Align reference numbers so that they do not cause an indent.
\newlength\mybibindent
\setlength\mybibindent{0pt}
\renewenvironment{thebibliography}[1]
    {\chapter*{\bibname}%
     \@mkboth{\MakeUppercase\bibname}{\MakeUppercase\bibname}%
     \list{\@biblabel{\@arabic\c@enumiv}}
          {\settowidth\labelwidth{\@biblabel{999}}
           \leftmargin\labelwidth
            \advance\leftmargin\dimexpr\labelsep+\mybibindent\relax\itemindent-\mybibindent
           \@openbib@code
           \usecounter{enumiv}
           \let\p@enumiv\@empty
           \renewcommand\theenumiv{\@arabic\c@enumiv}}
     \sloppy
     \clubpenalty4000
     \@clubpenalty \clubpenalty
     \widowpenalty4000%
     \sfcode`\.\@m}
    {\def\@noitemerr
      {\@latex@warning{Empty `thebibliography' environment}}
     \endlist}

% Some definitions.
\def\advisor#1{\gdef\@advisor{#1}}
\def\coadvisorOne#1{\gdef\@coadvisorOne{#1}}
\def\coadvisorTwo#1{\gdef\@coadvisorTwo{#1}}
\def\committeeInternal#1{\gdef\@committeeInternal{#1}}
\def\committeeInternalOne#1{\gdef\@committeeInternalOne{#1}}
\def\committeeInternalTwo#1{\gdef\@committeeInternalTwo{#1}}
\def\committeeExternal#1{\gdef\@committeeExternal{#1}}
\def\degreeyear#1{\gdef\@degreeyear{#1}}
\def\degreemonth#1{\gdef\@degreemonth{#1}}
\def\degreeterm#1{\gdef\@degreeterm{#1}}
\def\degree#1{\gdef\@degree{#1}}
\def\department#1{\gdef\@department{#1}}
\def\field#1{\gdef\@field{#1}}
\def\university#1{\gdef\@university{#1}}
\def\universitycity#1{\gdef\@universitycity{#1}}
\def\universitystate#1{\gdef\@universitystate{#1}}
\def\programname#1{\gdef\@programname{#1}}
\def\pdOneName#1{\gdef\@pdOneName{#1}}
\def\pdOneSchool#1{\gdef\@pdOneSchool{#1}}
\def\pdOneYear#1{\gdef\@pdOneYear{#1}}
\def\pdTwoName#1{\gdef\@pdTwoName{#1}}
\def\pdTwoSchool#1{\gdef\@pdTwoSchool{#1}}
\def\pdTwoYear#1{\gdef\@pdTwoYear{#1}}
