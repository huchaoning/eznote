\ProvidesClass{eznote}
\LoadClass{article}
\PassOptionsToPackage{quiet,no-math}{fontspec}
\RequirePackage[fontset=fandol,UTF8,scheme=chinese]{ctex}
\ctexset{autoindent=true}
\RequirePackage[fontsize=8.4pt]{fontsize}
\RequirePackage[bottom]{footmisc}
\RequirePackage{amsmath,amssymb,mathrsfs,physics,tcolorbox}
\RequirePackage[paper=b5paper,left=16mm,right=16mm,top=22mm,bottom=22mm,driver=xetex]{geometry}


% coding
\RequirePackage{listings}
\lstset{
    language=Python,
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


% font
\RequirePackage[T1]{fontenc}
\RequirePackage{anyfontsize,stix2,times,sourcecodepro}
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
  
\makeatletter
\def\maketitle{%
  \vspace*{-12mm}%
  {\centering\sffamily\LARGE\@title\par}%
  \bigskip\smallskip
}
\makeatother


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