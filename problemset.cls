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
\RequirePackage[default,varnothing]{fontsetup}
\RequirePackage{graphicx}


\newcommand{\img}{\operatorname{im}}
\newcommand{\Id}{\operatorname{id}}
\newcommand{\RR}{\mathbb{R}}
\renewcommand*{\qedsymbol}{$\QED$}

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


\newtheoremstyle{problemthm}
  {\topsep}
  {\topsep}
  {}
  {}
  {\bfseries}
  {.}
  { }
  {\thmname{#1}\thmnumber{ #2}{\thmnote{ (#3)}}}
\theoremstyle{problemthm}
\newtheorem{p}{Задача}

\newenvironment{s}
  {\begin{proof}[\textnormal{\textbf{Решение.}}]}
  {\end{proof}}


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
