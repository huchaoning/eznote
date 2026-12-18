\ProvidesClass{eznote}
\def\ez@language#1#2{\lowercase{\edef#1{#2}}}
\DeclareKeys{
  paper.code = \def\ez@paper{#1paper},
  code.code = \ez@language\ez@code{#1}
}
\SetKeys{paper=b5,code=py}
\ProcessKeyOptions
\LoadClass[\ez@paper]{article}

\PassOptionsToPackage{quiet,no-math}{fontspec}
\RequirePackage[fontset=fandol,UTF8,scheme=chinese]{ctex}
\ctexset{autoindent=true}
\RequirePackage[fontsize=8.4pt]{fontsize}
\RequirePackage[bottom]{footmisc}
\RequirePackage{amsmath,amssymb,mathrsfs,physics,tcolorbox}
\RequirePackage[hmargin=16mm,vmargin=22mm,driver=xetex]{geometry}


% coding
\RequirePackage{listings}
\lstalias{none}{}
\lstalias{py}{Python}
\lstalias[]{cpp}[11]{C++}
\lstalias{mma}{Mathematica}
\lstset{
    language=\ez@code,
    basicstyle=\footnotesize\ttfamily,
    columns=fixed,
    keywordstyle={\color[HTML]{af00db}},
    stringstyle={\color[HTML]{a31515}\slshape},
    commentstyle={\color[HTML]{008000}\itshape},
    backgroundcolor={\color[HTML]{f2f2f2}},
    numbers=none,
    breaklines=false,
    showspaces=false,
    showstringspaces=false,
    numberblanklines=false
}

\lstnewenvironment{ezcode}[1][\ez@code]{%
  \ez@language\ez@lang{#1}%
  \ifx\ez@lang\ez@code\else\lstset{language=\ez@lang}\fi
}{}


% font
\RequirePackage[T1]{fontenc}
\RequirePackage{anyfontsize,times,sourcecodepro}
\let\ez@text\text
\protected\def\text#1{\ez@text{\fontfamily{cmr}\selectfont #1}}
\RequirePackage{silence}
\WarningsOff[latexfont]


% cite
\RequirePackage{cite}
\bibliographystyle{ieeetr}


% page number
\RequirePackage{fancyhdr,lastpage,refcount}
\pagestyle{fancy}
\fancyhf{}
\fancyfoot[R]{\sffamily\small\thepage~/~\getpagerefnumber{LastPage}}
\renewcommand{\headrulewidth}{0pt}


% enumerate & itemize
\RequirePackage{enumitem}
\setlist{nosep}

\newcounter{ezquestion}
\newenvironment{ezqa}{%
  \begin{description}[leftmargin=2.7em,labelwidth=2.2em,labelsep=.5em,
                      align=left,listparindent=1em]
  \def\Q{%
    \setlength{\itemsep}{.5em}%
    \refstepcounter{ezquestion}%
    \item[Q\theezquestion.]\itshape}
  \def\A{%
    \setlength{\itemsep}{0pt}%
    \item[A\theezquestion.]\upshape}
}{\end{description}}


% title & section
\RequirePackage{titlesec}
\titleformat{\section}[block]
  {\sffamily\Large\raggedright}
  {\thesection}{1em}{}
  
\titleformat{\subsection}[block]
  {\sffamily\large\raggedright}
  {\thesubsection}{1em}{}

\titleformat{\subsubsection}[block]
  {\sffamily\normalsize\raggedright}
  {\thesubsubsection}{1em}{}
  
\author{}
\def\maketitle{%
  \vspace*{-12mm}%
  {\centering\sffamily\LARGE\@title\par}%
  \ifx\@author\@empty\else
    \medskip
    {\centering\normalsize\itshape\let\and\quad\@author\par}%
  \fi
  \bigskip\smallskip
}


% footnote
\RequirePackage[unicode=true,breaklinks=true,colorlinks=true,pdfusetitle]{hyperref}
\definecolor{urlblue}{RGB}{46,46,177}
\hypersetup{allcolors=urlblue, pdfborder={0 0 0}}

\renewcommand{\thefootnote}{\roman{footnote}}
\let\originalfootnote\footnote
\renewcommand{\footnote}[1]{%
  \unskip\thinspace
  \originalfootnote{\thinspace #1 \medskip}
  \unskip\thinspace
}

\endinput
