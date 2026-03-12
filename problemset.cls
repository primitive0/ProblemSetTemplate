\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{problemset}[2026/02/01 Custom Problem Set Class]

\DeclareOption{draft}{
  \PassOptionsToClass{\CurrentOption}{article}
}
\DeclareOption*{
  \ClassWarning{problemset}{Unknown option '\CurrentOption'}
}
\ProcessOptions\relax

\LoadClass[11pt]{article}

\RequirePackage[letterpaper,margin=1in,bottom=0.7in]{geometry}
\RequirePackage{mathtools}
\RequirePackage{amsthm}
\RequirePackage[english,russian]{babel}
\RequirePackage{fontspec}
\RequirePackage{unicode-math}
\RequirePackage{graphicx}
\RequirePackage{tcolorbox}

\setmainfont{Libertinus Serif}
\setmathfont{Libertinus Math}
\setsansfont{Libertinus Sans}
\setmonofont{Libertinus Mono}


\newcommand{\img}{\operatorname{im}}
\newcommand{\Id}{\operatorname{id}}
\newcommand{\RR}{\mathbb{R}}
\renewcommand{\gcd}{\operatorname{НОД}}
\newcommand{\lcm}{\operatorname{НОК}}
\renewcommand{\qedsymbol}{$\QED$}

% TODO: remove this command
\newcommand\SetSymbol[1][]{\nonscript\:#1\vert\allowbreak\nonscript\:\mathopen{}}
\providecommand\given{}
\DeclarePairedDelimiterX\Set[1]\{\}{\renewcommand\given{\SetSymbol[\delimsize]}#1}

\newcommand*{\setdef}[1]{
  \begingroup
    \def\suchthat{\mathrel{}\middle|\mathrel{}}
    \left\{#1 \right\}
  \endgroup
}


\newcounter{problem}
\definecolor{problemframe}{HTML}{1F4E79}
\definecolor{problemback}{HTML}{F7FAFC}
\definecolor{problemtitle}{HTML}{1F4E79}
\newenvironment{p}[1][]{
  \stepcounter{problem}
  \begin{tcolorbox}[
    colback=problemback,
    colframe=problemframe,
    colbacktitle=problemtitle,
    coltitle=white,
    title={Задача \theproblem\if\relax\detokenize{#1}\relax\else\ (#1)\fi},
  ]
}{
  \end{tcolorbox}
}

\newenvironment{s}{
  \begin{proof}[\textnormal{\textbf{Решение.}}]
}{
  \end{proof}
}


\newcommand{\Title}[3]{
  \begingroup
    \setlength{\parindent}{0pt}
    \setlength{\parskip}{0pt}

    \vspace*{0.2\baselineskip}
    {\Huge\bfseries #1\par}
    \vspace{2\baselineskip}
    {\bfseries #2\par}
    {\itshape #3\par}
    \vspace{2.4\baselineskip}
  \endgroup
}

% TODO: https://fanpu.io/blog/2023/latex-tips/
% TODO: https://paulwintz.com/latex-macros/
% TODO: https://paulwintz.com/latex-macros/set-builder-notation

\endinput
