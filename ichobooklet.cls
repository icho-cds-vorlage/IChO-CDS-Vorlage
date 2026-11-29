%% LaTeX2e class for ichobooklet
%% originally taken from iphobooklet by stpet 20170106
%% xmiao 20231202
%%

% Class Initialisation
% =====================
\NeedsTeXFormat{LaTeX2e}[2020-10-01]
\ProvidesClass{ichobooklet}[2023/12/02 xmiao]

% Versions
% =========
\ifnum\ifdefined\klasse 0\else 1\fi\ifdefined\bundesland 0\else1\fi=0
  \usepackage[\solution,rd\round,ex\exam,c\code, \klasse, \bundesland, \wettbewerb, s\scannable]{optional}
\else
  \usepackage[\solution,rd\round,ex\exam,c\code, \wettbewerb, s\scannable]{optional}
\fi

\opt{icho}{\LoadClass[fontsize=10pt,a4paper,toc=flat]{scrartcl}} % Class KOMA-article
\opt{cds}{\LoadClass[fontsize=11pt,a4paper,toc=flat]{scrartcl}}

% Enforce PDFLaTeX
% =================
\RequirePackage{iftex}
\ifPDFTeX
  \pdfminorversion=7
\else
  \ClassError{ichobooklet}
    {This class currently requires pdfLaTeX}
    {Compile with pdfLaTeX, or add an engine-specific font setup.}
\fi

%  Package setup
% ===============
   
%  Set up German language and proper character support
\RequirePackage[ngerman]{babel}
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}

%  Font Setup
\opt{cds}{
  \RequirePackage{newtxtext,newtxmath}  % new font for CDS for same font in math an text
}
\opt{icho}{
  \RequirePackage[sfdefault]{noto}       % auch ähnlich IPN-Schrift
}

%%% Outdated fonts, will be deleted in further version
%\usepackage[sfdefault,book]{FiraSans}  %näher an IPN-Schrift, aber SI passt sich nicht an Mathe oder Text an
%\usepackage{cmbright}         % use Computer Modern (SF) Font generally
% (also for math mode)
%%% Outdated font Ende

\RequirePackage{textcomp}
\RequirePackage[shortcuts]{extdash}
\RequirePackage{scrlayer-scrpage} % control of headers and footers
\RequirePackage{totpages}         % allows to find total number of pages (package lastpage led to issues with tikzexternalize)

\RequirePackage{savesym}
\savesymbol{Bbbk}
\savesymbol{openbox}
\RequirePackage{mathtools}        % mathtools also loads amsmath
\RequirePackage{amssymb,amsthm,amscd,autobreak}
\restoresymbol{AMS}{Bbbk}
\restoresymbol{AMS}{openbox}
\RequirePackage{esvect,bigints}
\RequirePackage{apacite}          % Bibtex citing in APA style
\RequirePackage[labelsep=colon, figurename=Abb.]{caption}
\RequirePackage{graphicx}
\RequirePackage{placeins}
\RequirePackage{here}
\RequirePackage{picinpar,wrapfig}
\RequirePackage{epstopdf}
\RequirePackage{xcolor}
%\usepackage{wallpaper}
\RequirePackage{needspace}
\RequirePackage{environ} % Inhalt von Umgebungen sammeln (teilaufgabekasten)

% \usepackage{framed}
\RequirePackage{mdframed}
\RequirePackage{qrcode}
\RequirePackage{array}
\newcolumntype{C}[1]{>{\centering\arraybackslash}m{#1}} % vertikal und horizontal zentrierte Tabellenzellen mit fester Breite, z.B. C{3cm}
\newcolumntype{L}[1]{>{\arraybackslash}m{#1}}
\newcolumntype{R}[1]{>{\raggedleft\arraybackslash}m{#1}}
\RequirePackage{longtable}
\RequirePackage{multirow}
\RequirePackage{booktabs}
\RequirePackage{makecell}
\RequirePackage{tabularx}                % for tables with fixed width
\RequirePackage{colortbl}
\RequirePackage{tabularray}              % more options with other table type; supports directly the functions of array, longtable, multirow, makecell, tabularx and colortbl
%\usepackage{enumerate}              % Deprecated, superseeded by enumitem
\RequirePackage[shortlabels]{enumitem}
\RequirePackage{wasysym}                 % WASY2 fonts (glyphs, ...)
\RequirePackage{ifthen}                  % ifthenelse used for markings
\RequirePackage{xspace}                  % for blank space at end of macros
\RequirePackage{icomma,siunitx}


% SI-Unit Setup 
% =============
\sisetup{
  % locale = DE,                     % German formatting is already enforced by rest of the commands
  output-decimal-marker = {,},
  group-separator = {},
  exponent-product = \cdot,
  per-mode = reciprocal,
  inter-unit-product = \ensuremath{{}\cdot{}},
  separate-uncertainty,
  mode = match
}
\DeclareSIUnit\angstrom{\text{\r{A}}}
\DeclareSIUnit\bar{bar}
\DeclareSIUnit\atm{atm}
\DeclareSIUnit\atomicmassunit{u}
\DeclareSIUnit\debye{D}
\DeclareSIUnit\ppm{ppm}

% Tikz Setup
% ===========
\RequirePackage{tikz}
\usetikzlibrary{babel}
\usetikzlibrary{arrows.meta}
\usetikzlibrary{positioning}
\usetikzlibrary{patterns}
\usetikzlibrary{angles}
\usetikzlibrary{quotes}
\usetikzlibrary{calc}
%    \usetikzlibrary{decorations.pathmorphing}
%    \usetikzlibrary{decorations.shapes}
%    \usetikzlibrary{decorations.markings}

\RequirePackage{pgfplots}
\pgfplotsset{compat=1.18}
%    \usetikzlibrary{external} % Package für tikzexternalize
%    \usetikzlibrary{pgfplots.external} % Dasselbe für pgfplots
%      \tikzexternalize[prefix=tikz_pictures/]  % activate externalization with specific output folder
% in case of problems with externalize only use definition of \tikzsetnextfilename below and uncomment three lines above
\newcommand{\tikzsetnextfilename}[1]{} % to avoid difficulties with alternative use of tikzexternalize

\RequirePackage[most]{tcolorbox} % formulas, breakable antwortkasten
\RequirePackage[nomessages]{fp} % calculations umbruchkasten
\RequirePackage{xintexpr} %point calculation
\RequirePackage{calc} %length calculations
%\usepackage{pgffor}                      % Already loaded by Tikz
\RequirePackage{expl3} %OC Kasten
\RequirePackage{xparse}
\RequirePackage{stringstrings} % MC fix

% Chemistry Setup
% ================
\RequirePackage{chemformula}
\RequirePackage{chemmacros}
\opt{icho}{
  \RequirePackage{chemgreek,upgreek}
  \selectchemgreekmapping{upgreek}
} % gives error with new font -> \si{\mu}
\RequirePackage{chemfig}

\newcommand{\actualscale}{1.0} % give here your wished scale
\catcode`\_=11
\pgfmathsetmacro{\currentscale}{\actualscale}
\tikzset{
  shrtdbl/.code 2 args={
    \tikzset{,shorten >= 0pt,shorten <= 0pt}\global\CF_addtomacro\CF_currentbondstyle{,shorten >= #1*\currentscale,shorten <= #2*\currentscale}
  },
  smb/.style={
    shrtdbl={0.625mm}{0.625mm}
  },
  lmb/.style={
    shrtdbl={0.0mm}{0.0mm}
  }
}
\catcode`\_=8
\setchemfig{
  atom style={scale=\actualscale},
  atom sep = 5.08mm,
  angle increment = 30,
  double bond sep = 0.9144mm,
  compound sep = 7em,
  arrow offset = 2.0em,
  bond style = {smb, line width=0.21mm},
}
\RequirePackage{modiagram}
\RequirePackage{endiagram}
\RequirePackage{newfloat} %scheme Umgebung (die Alternative chemscheme f\"uhrt zu Problemen, wenn die Tabellenbeschriftung \"uber Tabellen soll, daher selbst gebaut)
\DeclareFloatingEnvironment[
  fileext=los,
  listname={Schemenverzeichnis}, % Titel der Liste
  name=Schema,                 % Beschriftung vor der Nummer
  placement=tbp
]{scheme}
\providecommand{\listschemename}{Schemenverzeichnis}
\AtBeginDocument{\crefname{scheme}{Schema}{Schemen}\Crefname{scheme}{Schema}{Schemen}}
\makeatletter
\renewcommand*{\listofschemes}{%
  \begingroup
  \setlength\parskip{2pt}%
  \subsection{\listschemename}%
  \@starttoc{los}%
  \vspace*{-3pt}%
  \endgroup
}
\makeatother

\RequirePackage[hidelinks]{hyperref}
\RequirePackage{cleveref}

% Miscellaneous SetUp
% ====================
%\usepackage{blindtext}
\RequirePackage[normalem]{ulem}
\RequirePackage[final]{pdfpages}
\RequirePackage{etoolbox}
\RequirePackage{subfiles}
\RequirePackage{todonotes}

%  global variables
% =========================================
%renewcommand definiert nur innerhalb der aktuellen Gruppe um; f\"ur globale Umdefinition grenewcommand
\makeatletter
\def\gnewcommand{\g@star@or@long\gnew@command}
\def\grenewcommand{\g@star@or@long\grenew@command}
\def\g@star@or@long#1{%
  \@ifstar{\let\l@ngrel@x\global#1}{\def\l@ngrel@x{\long\global}#1}}
\def\gnew@command#1{\@testopt{\@gnewcommand#1}0}
\def\@gnewcommand#1[#2]{%
\kernel@ifnextchar [{\@gxargdef#1[#2]}%
  {\@argdef#1[#2]}}
\let\@gxargdef\@xargdef
\patchcmd{\@gxargdef}{\def}{\gdef}{}{}
\let\grenew@command\renew@command
\patchcmd{\grenew@command}{\new@command}{\gnew@command}{}{}
\makeatother

\newlength{\boxheight}

\newcounter{multeilaufpunkt}
\newcounter{mulaufgabenpunkte}
\newcommand{\tasktitle}{holder} % Platzhalter
\newcommand{\taskpoints}{xx} % Platzhalter
\newcommand{\taskweight}{yy}
\newcommand{\ocscale}{0.9}
\newcommand{\vergleichshilfe}{Platzhalter}
%\newcommand{\zusatzargument}{0}
\graphicspath{{./Abbildungen/}}
\newlength{\contentheight} % fuer umbrechbaren Antwortkasten
\newlength{\targetheight}  % fuer umbrechbaren Antwortkasten
\newlength{\remainingheight} % fuer umbrechbaren Antwortkasten

%  "simple" commands for task writing
% =========================================
\opt{1,2}{\RequirePackage[highlight=true]{soup} % For Crossword Puzzles % Musterlösung
}
\opt{0}{\RequirePackage{soup}}

\newcommand{\getheightoftext}[1]{\settoheight\boxheight{\vbox{#1}}}

% Operator
\newcommand{\operator}[1]{\uline{\textbf{#1}}}

% disables overfull and underfull h(and v)box warnings
\hfuzz=0.4cm
\vfuzz=0.2cm
%\hbadness=10000

% #1 height, #2 text (solution), #3 text (exam version)
\newcommand{\kasten}[3]{%
  \par
  \setlength{\boxheighti}{#1}%
  % fbox/parbox overhead (frame + sep) plus a small safety margin
  \addtolength{\boxheighti}{12pt}%
  \ifdim\pagegoal=\maxdimen
    \setlength{\remainingpage}{\textheight}% empty page: \pagegoal is not set yet
  \else
    \setlength{\remainingpage}{\dimexpr\pagegoal-\pagetotal\relax}%
  \fi
  \ifdim\remainingpage<\boxheighti
    \umbruchkasten{#1}{#2}{#3}{0pt}{0pt}{0pt}
  \else
    \festkasten{#1}{#2}{#3}%
  \fi
}


% Standard-Antwortkasten: 1:H\"ohe, 2: Text/Bilder, 3 Text/Bilderf in Version 0 (addierte Punktzahl wird in Rand ausgegeben und zur\"uckgesetzt)
\newlength{\kastenueberstand} % Antwortkaesten ragen so weit nach links und rechts ueber den Text hinaus (in teilaufgabekasten: 1mm)
\newcommand{\festkasten}[3]{
  \ifdim\kastenueberstand>0pt\hspace*{-\kastenueberstand}\fi
  \fbox{\parbox[b][#1][t]{\linewidth-6.8pt+2\kastenueberstand}{
    \opt{1,2}{\textcolor{solutioncolor}{#2}}\opt{0}{#3\textcolor{white}{.}}
  }}
  \punkteausgabe
} %letzte geschweifte Klammer weglassen funktioniert meist, aber manchmal erzeugt es unverst\"andliche Fehlermeldungen

%Kasten ohne opt-Integration, darf in keiner Variante vollstaendig leer sein
\newcommand{\selfkasten}[2]{
  \ifdim\kastenueberstand>0pt\hspace*{-\kastenueberstand}\fi
  \fbox{\parbox[b][#1][t]{\linewidth-6.8pt+2\kastenueberstand}{
    #2
  }}
  \punkteausgabe
} 

\newlength{\someheighti}
\newlength{\boxheighti}
\newlength{\remainingheighti}
\newlength{\arrowheighti}
\newlength{\someheightii}
\newlength{\zeropti}
\newlength{\linebreaki}
\newlength{\vspacei}
\setlength{\arrowheighti}{34pt}%
\RequirePackage{framed}
\RequirePackage{lipsum}
\newlength{\remainingpage}
\newsavebox{\measureboxi}
\newsavebox{\measureboxii}
\newsavebox{\measureboxiii}


\newcommand{\solutioni}[3]{%
    % Inhalt in Box messen
    \sbox{\measureboxi}{\parbox{\linewidth}{#2}}%
    \setlength{\someheighti}{\ht\measureboxi+\dp\measureboxi}%
    \sbox{\measureboxii}{\parbox{\linewidth}{#3}}%
    \setlength{\someheightii}{\ht\measureboxii+\dp\measureboxii}%
    \sbox{\measureboxiii}{\parbox{\linewidth}{\ \\}}%
    \setlength{\linebreaki}{\ht\measureboxiii+\dp\measureboxiii}%
    \setlength{\boxheighti}{#1}%
    % Verbleibender Platz auf der aktuellen Seite
    \setlength{\remainingpage}{\dimexpr\pagegoal-\pagetotal\relax}
    
    % Pfeil rechts im Rand, wenn Box auf nächste Seite umbricht
    \ifdim\remainingpage<\boxheighti
        \noindent\rlap{\hspace*{\linewidth+0.3cm}\ch{n>}}\vspace{-\arrowheighti}%
    \else
        \ifdim\remainingpage<\someheighti
            \noindent\rlap{\hspace*{\linewidth+0.3cm}\ch{n>}}\vspace{-\arrowheighti}%
        \fi
    \fi
    % Box setzen
    \opt{1,2}{%
        {\color{black}%
        \begin{framed}%
            #2%
            % Füllhöhe, falls Box größer als Inhalt
            \ifdim\boxheighti>\someheighti
                \setlength{\remainingheighti}{\boxheighti-\someheighti}%
                \setlength{\vspacei}{\remainingpage-\someheighti-\arrowheighti-18pt}%
                \setlength{\zeropti}{0pt}
                \the\vspacei\\
                \ifdim\vspacei>\zeropti
                    \\\vspace*{\vspacei}%
                \else
                    \\\vspace*{0pt}% 
                \fi
                \\\vspace*{\boxheighti-\remainingpage+\arrowheighti+18pt-\linebreaki}
            \else
                % Warnung am Ende innerhalb der Box
                {\color{red} \\!!!DU KEK!!! - dein Kasten ist zu kurz}%
            \fi
        \end{framed}}\punkteausgabe%
    }%
    \opt{0}{%
        {\color{black}%
        \begin{framed}%
            #3 \ %
            % Füllhöhe, falls Box größer als Inhalt
            \ifdim\boxheighti>\someheightii
                \setlength{\remainingheighti}{\boxheighti-\someheightii}%
                \\\vspace*{\remainingpage-\someheightii-\arrowheighti-18pt}%
                \\\vspace*{\boxheighti-\remainingpage}%
            \else
                % Warnung am Ende innerhalb der Box
                {\color{red} \\!!!DU KEK!!! - dein Kasten ist zu kurz}%
            \fi
        \end{framed}}%
    }%
    \the\remainingpage\\
    \the\someheighti\\
    \the\boxheighti\\
    \the\someheightii\\
    \the\linebreaki\\
    \the\vspacei\\
    \the\arrowheighti\\
}

% Kasten mit Umrandung und Kästchen anhand der Punktzahl
% ACHTUNG Punkte für Inhalt des Kastens müssen einzeln gesetzt werden!
% #1 Höhe
% #2 Kastentext (#2 bei Kasten)
% #3 Kastentext für Klausur (#3 bie Kasten)
% #4 Aufgabentext Vor Kasten
% #5 Punkte
\newcommand{\testkasten}[1]{
  \getheightoftext{#1}
  \fbox{\parbox[b][\boxheight]{\linewidth}{#1}}
}

\ExplSyntaxOn
\NewDocumentCommand { \iterargs } { m m }
{
  \clist_item:nn { #1 } { #2 }
}
\ExplSyntaxOff

\NewDocumentCommand{\fboxparboxargs}{m}{
  % Split the input into items using \\ as the linebreak delimiter
  \seq_set_split:NnV \l_tmpa_seq { \\ } { #1 }
  % Begin creating the output
  \seq_map_inline:Nn \l_tmpa_seq {
    \fbox{%
      \parbox[c][4cm][c]{5cm}{% Set height (4cm), width (5cm), and alignment (centered)
        \seq_set_split:NnV \l_tmpb_seq { & } { ##1 }
        \seq_map_inline:Nn \l_tmpb_seq {
          ##1\par % Add each part in a new paragraph
        }
      }
    }\par\vspace{1em} % Add space between boxes
  }
}

\ExplSyntaxOff

% Bewertungskästchen für 0, 0.5, 1, 1.5, ..., #1 Punkte.
%
% #1: maximal erreichbare Punktzahl; muss ein nichtnegatives
%     Vielfaches von 0.5 sein.
\newlength{\bewertungskaestchenabstand}        
\setlength{\bewertungskaestchenabstand}{2pt}     % Abstand zwischen Kästchen
\newcommand{\bewertungskaestchen}[1]{%
  \begingroup
    % Eingabe prüfen und Anzahl der Halbpunkt-Schritte bestimmen.
    \ifdim#1pt<0pt\relax
      \ClassError{ichobooklet}
        {Ungueltige Punktzahl '#1'}
        {Die Punktzahl muss nichtnegativ und ein Vielfaches von 0.5 sein.}%
      \def\bewertungsmax{0}%
    \else
      \xintifInt{\xintFloatMul{#1}{2}}%
        {%
          \edef\bewertungsmax{%
            \xintNum{\xintFloatMul{#1}{2}}%
          }%
        }%
        {%
          \ClassError{ichobooklet}
            {Ungueltige Punktzahl '#1'}
            {Die Punktzahl muss nichtnegativ und ein Vielfaches von 0.5 sein.}%
          \def\bewertungsmax{0}%
        }%
    \fi

    \vbox{%
      % Do not let normal baseline spacing affect the rows.
      \offinterlineskip

      \foreach \bewertungsindex in {0,...,\bewertungsmax}{%
        \hbox{%
          \quadrat
          \ifodd\bewertungsindex\relax
          \else
            \textbf{%
              \ \number\numexpr\bewertungsindex/2\relax
            }%
          \fi
        }%

        % Add the gap only between boxes, not after the final box.
        \ifnum\bewertungsindex<\bewertungsmax\relax
          \kern\bewertungskaestchenabstand
        \fi
      }%
    }%
  \endgroup
}

% Kasten mit Umrandung und Kästchen anhand der Punktzahl
% ACHTUNG Punkte für Inhalt des Kastens müssen einzeln gesetzt werden!
% #1 Höhe
% #2 Kastentext (#2 bei Kasten)
% #3 Kastentext für Klausur (#3 bie Kasten)
% #4 Aufgabentext Vor Kasten
% #5 Punkte

\newcommand{\punktekasten}[5]{%
  \fbox{\parbox[b][#1][t]{\linewidth-9pt}{%
    \begin{minipage}[t]{\linewidth-30pt}%
      #4\\
      \getheightoftext{#4\\}
      \fbox{\parbox[b][#1-\boxheight][t]{\linewidth-6.8pt}{\opt{1,2}{#2}\opt{0}{#3\textcolor{white}{.}}}}%
    \end{minipage}%
    \hfill%
    \begin{minipage}[t]{20pt}%
      \vspace*{\boxheight}
      \bewertungskaestchen{#5}%
    \end{minipage}%
  }}
}%

%umbrechbarer Antwortkasten
\newcommand{\FPtruncate}[2]{\FPeval\truncatehelpone{round(#2:0)}\FPsub{\truncatehelptwo}{#2}{0.5}\FPeval\truncatehelpthree{round(truncatehelptwo:0)}\ifthenelse{\equal{\truncatehelpone}{\truncatehelpthree}}{\FPeval{#1}{\truncatehelpone}}{\FPeval{#1}{\truncatehelpthree}}} %Funktion fuer Abschneiden von Nachkommastellen (1. Argument: Zielvariable; 2. Argument: Ausgangswert oder Variable)
\newcommand{\calculateLinesToFill}[2]{%Leerzeilen, bis Kasten die gewuenschte Groesse erreicht (1. Argument: Groesse, 2. Argument: Inhalt)
  \settototalheight{\contentheight}{\parbox{\linewidth}{#2}} % Measure height of the content; doppeltes Aufrufen des Textes verdoppelt gez\"ahlte Punktzahl %Punktzahl korrigieren und wieder global machen
  \setlength{\targetheight}{#1}
  \setlength{\remainingheight}{\targetheight - \contentheight} % Calculate remaining height
  \FPdiv{\lines}{\csname rem@pt\expandafter\endcsname\the\dimexpr\remainingheight}{\csname rem@pt\expandafter\endcsname\the\dimexpr\baselineskip} % Calculate number of lines needed; dazu zuerst Einheit entfernen
  \FPtruncate{\completelines}{\lines} %number of complete lines
  \FPsub{\brokenlines}{\lines}{\completelines}\FPmul{\brokenlinesspace}{\csname rem@pt\expandafter\endcsname\the\dimexpr\baselineskip}{\brokenlines} %fehlender Abstand fuer nicht mehr volle Zeile
}
%Hinweispfeil fuer 2. Seite
\NewChemArrow{n>}{
  \draw[chemarrow,-cf]
  (cf_arrow_start)
  .. controls ([yshift=3ex]cf_arrow_mid) ..
  (cf_arrow_end);
}
\newcommand{\umbruchkasten}[6]{%
  \marginpar{\vspace*{1mm}\ch{n>}}\vspace*{-1mm}\begin{tcolorbox}[colback=white, colframe=black, sharp corners, boxrule=0.4pt, breakable, top=0.5pt, left=0.5pt, right=0.5pt, bottom=0.5pt, use color stack] %ohne color stack ist erster Absatz nach Umbruch schwarz, unabhaengig von textcolor
    \opt{1,2}{\textcolor{solutioncolor}{#2}}\opt{0}{#3}\calculateLinesToFill{#1}{\opt{1,2}{#2}\opt{0}{#3}}\foreach \n in {1,...,\FPprint{\completelines}}{\textcolor{white}{\\\parbox[b][\baselineskip][]{\linewidth}{.}}}\vspace*{\FPprint\brokenlinesspace pt}\vspace*{\opt{0}{#4}\opt{1}{#5}\opt{2}{#6}} %erste drei Argumente wie \festkasten, Argumente vier bis sechs als manuelle Korrektur (zusaetzliche Laenge fuer die Kaesten der Versionen 0 bis 2); fuer Umbrechbarkeit keine vbox sondern mit weißem Punkt gefuellte Zeilen
  \end{tcolorbox}
  \setcounter{multeilaufpunkt}{\xintPFloat{\themulteilaufpunkt/2}}
  \punkteausgabe
}

%Teilaufgaben und deren Punkteberechnung
\newcommand{\spacecontrol}{%Fehlermeldung, wenn Leerzeichen vor Punktausgabe
  \ifhmode
    \ifdim\lastskip=0pt\relax
    \else \todo{Kein Leerzeichen vor Punktangabe}
    \fi
  \fi
}
\newcommand{\punkte}[1]{%kleinstes moegliches Inkrement 0.05 wegen Faktor 20
  \spacecontrol\opt{2}{\textnormal{\textcolor{red}{~(\SI{#1}{}\,P.)}}}%
  \xintifInt{\xintFloatMul{#1}{20}}{\addtocounter{multeilaufpunkt}{\xintNum{\xintFloatMul{#1}{20}}}}{\todo{Zu kleiner Punktbruch-teil}}%
} % Im Text Leerzeichen davor nicht n\"otig, danach aber schon (falls nicht ein Satzzeichen kommt); nur Zahl eintragen, mit Punkt als Dezimaltrennzeichen
\newcommand{\punktehalbieren}{\addtocounter{multeilaufpunkt}{\xintNum{\xintFloatMul{\themulteilaufpunkt}{-0.5}}}}
\RequirePackage{alphalph}
\makeatletter % nach Teilaufgabe z) mit aa) weiter
\newcommand{\alphalphfmt}[1]{\@alphalphfmt{#1}}  % Define the \alphalph wrapper for enumitem 
\newcommand{\@alphalphfmt}[1]{\alphalph{\value{#1}}}   % Internal representation 
\AddEnumerateCounter{\alphalphfmt}{\@alphalphfmt}{aa} % Register this new format
\newcounter{teilaufgabennr} % Zaehler fuer a), b), ...; global, damit er ueber die Kasten hinweg weiterzaehlt
\newcommand{\teilaufgabenlabel}{\alphalphfmt{teilaufgabennr})}
\makeatletter
\newcommand{\teilaufgabe}[2]{%
  \stepcounter{teilaufgabennr}%
  \begin{enumerate}[label={\teilaufgabenlabel}]
     \item {\interlinepenalty=10000 \clubpenalty=10000 \widowpenalty=10000 #1\renewcommand{\vergleichshilfe}{#2}\ifdefstring{\vergleichshilfe}{}{}{\newline\textit{\underline{Hinweis:} #2}}\par\nobreak}
    \par\nobreak
    \@endparpenalty=10000
  \end{enumerate}
  \@endparpenalty=-\@lowpenalty
  \nobreak
} %1: Aufgabentext, 2:Hinweis (leer lassen, wenn keiner)
\makeatother
\newcommand{\kommentar}[1]{\opt{2}{\opt{cds}{\textnormal{\textcolor{cdscolor}{#1}}}\opt{icho}{\textnormal{\textcolor{violet}{#1}}}}}
\newcommand{\sol}[1]{\opt{1,2}{#1}} %solution

%Punkte einer Teilaufgabe ausgeben, wenn kein Antwortkasten (in Querformat \MC integriert)
\newcommand{\punkteausgabe}{
  \Needspace{3\baselineskip}
  \opt{2}{\marginpar{\textnormal{\textcolor{red}{\SI{\xintPFloat{\themulteilaufpunkt/20}}{}~P.}}}} %Zaehler nur integer, aber dafuer vor doppelt zaehlen geschuetzt --> 0.05 Schritte werden durch Faktor 20 unterstuetzt
  \addtocounter{mulaufgabenpunkte}{\themulteilaufpunkt}
  \setcounter{multeilaufpunkt}{0}
  \par \bigskip
}
\newcommand{\punkteausgabeNoBreak}{ %fuer Verwendung nach float-Objekten, die schon genug Absatz erzeugen
  \opt{2}{\marginpar{\textnormal{\textcolor{red}{\SI{\xintPFloat{\themulteilaufpunkt/20}}{}~P.}}}} %Zaehler nur integer, aber dafuer vor doppelt zaehlen geschuetzt --> 0.05 Schritte werden durch Faktor 20 unterstuetzt
  \addtocounter{mulaufgabenpunkte}{\themulteilaufpunkt}
  \setcounter{multeilaufpunkt}{0}
  \par
}

% Grosser, umbrechbarer Kasten um eine komplette Teilaufgabe mit abgetrenntem Streifen (1cm) am rechten Rand
% In der Betreuerversion werden die Punkte (statt per marginpar, das in Kaesten nicht funktioniert) im Streifen ausgegeben
\newlength{\teilstreifenbreite}
\newlength{\teilverbindung} % empirische Korrektur, damit verbundene Kaesten (Stern) exakt an der gemeinsamen Linie anschliessen
\setlength{\teilverbindung}{6.5pt}
\setlength{\teilstreifenbreite}{1cm}
\newcommand{\teilstreifenpunkte}{%
  \opt{2}{\par\nointerlineskip\vbox to 0pt{\vss\hbox to 0pt{\hspace*{\linewidth+4pt+3mm}\textnormal{\textcolor{red}{\small\SI{\xintPFloat{\themulteilaufpunkt/20}}{}\,P.}}\hss}}}% Punkte unabhaengig von der horizontalen Position am Ende des letzten Elements (Kasten, MC-Tabelle, ...) in den Streifen setzen
  \addtocounter{mulaufgabenpunkte}{\themulteilaufpunkt}%
  \setcounter{multeilaufpunkt}{0}%
}
% Rahmen wird in overlay fuer jedes Teilstueck selbst gezeichnet, damit der Kasten an jedem Seitenumbruch geschlossen ist
% teilkasten: im letzten Teilstueck wird der untere Rand um \bigskipamount nach oben gezogen, um den Abstand am Ende von \punkteausgabe auszugleichen (Kasten endet i.d.R. mit einer Punkteausgabe)
\tcbset{
  teilkasten basis/.style={enhanced, breakable, colback=white, frame hidden, sharp corners, boxrule=0pt, left=4pt, right=\teilstreifenbreite+4pt, top=4pt, bottom=0.8pt, use color stack, before skip=\dimexpr0.5\baselineskip\relax, after skip=\dimexpr0.5\baselineskip\relax}, % bottom=0.8pt: zusammen mit boxsep (1mm) und Linienbreite ergibt das 4pt Abstand zwischen letztem Kasten und Rahmen
  teilkasten/.style={teilkasten basis,
    overlay first and middle={\draw[line width=0.4pt] (frame.south west) rectangle (frame.north east);
      \draw[line width=0.4pt] ([xshift=-\teilstreifenbreite]frame.north east) -- ([xshift=-\teilstreifenbreite]frame.south east);},
    overlay unbroken and last={\draw[line width=0.4pt] ([yshift=\bigskipamount]frame.south west) rectangle (frame.north east);
      \draw[line width=0.4pt] ([xshift=-\teilstreifenbreite]frame.north east) -- ([xshift=-\teilstreifenbreite,yshift=\bigskipamount]frame.south east);}},
  teilkasten verbunden/.style={teilkasten, before skip=0pt}
}
% Umgebung [Mindestplatz]{Text}{Hinweis}: wie \teilaufgabe{Text}{Hinweis}, aber die Teilaufgabe steht in einem grossen, umbrechbaren Kasten; Ende mit \end{teilaufgabekasten}
% Der Platzbedarf wird automatisch aus dem Inhalt bestimmt: Der Inhalt wird einmal in eine Box gesetzt (Zaehler werden danach zurueckgesetzt).
% Ist der Kasten niedriger als \teilkastenmax, beginnt er nur dort, wo er komplett auf die Seite passt; sonst gilt der Mindestplatz (Standard 8 Zeilen)
\makeatletter
\newsavebox{\tkbox}
\newlength{\tkbreite}
\newlength{\tkhoehe}
\newlength{\teilkastenmax}
\setlength{\teilkastenmax}{0.6\textheight}
\newcommand{\tkzaehler}{multeilaufpunkt,mulaufgabenpunkte,teilaufgabennr,equation,figure,table,scheme,footnote,mpfootnote}
\newcommand{\tkspeichern}{\@for\tk@c:=\tkzaehler\do{\@ifundefined{c@\tk@c}{}{\expandafter\xdef\csname tksave@\tk@c\endcsname{\the\value{\tk@c}}}}}
\newcommand{\tkzuruecksetzen}{\@for\tk@c:=\tkzaehler\do{\@ifundefined{c@\tk@c}{}{\setcounter{\tk@c}{\csname tksave@\tk@c\endcsname}}}}
% Aenderungen von Befehlen innerhalb des Kastens (gilt beim Messen und beim Setzen)
\newcommand{\tkredefs}{%
  \renewcommand{\punkteausgabe}{\teilstreifenpunkte\par\vspace{\dimexpr\bigskipamount\relax}}% starrer Abstand (ohne Dehnung), damit verbundene Kaesten exakt anschliessen
  \renewcommand{\punkteausgabeNoBreak}{\teilstreifenpunkte\par}%
  \renewcommand{\kasten}[3]{\festkasten{##1}{##2}{##3}}% in einem Kasten immer fester Kasten (umbrechbare Kaesten koennen nicht in umbrechbaren stehen)
  \setlength{\kastenueberstand}{1mm}% Antwortkaesten ragen um boxsep ueber den Text hinaus: 4pt Abstand zum aeusseren Rahmen (wie bei den Unteraufgaben)
}
\newcommand{\tkverarbeiten}[1]{%
  \tkspeichern
  \setlength{\tkbreite}{\dimexpr\linewidth-\teilstreifenbreite-8pt-2mm\relax}%
  \sbox{\tkbox}{\vbox{\hsize=\tkbreite\linewidth=\tkbreite\parindent=0pt\relax\tkredefs\teilaufgabe{\tkkopf}{\tkhinweis}#1\par}}%
  \tkzuruecksetzen
  \setlength{\tkhoehe}{\dimexpr\ht\tkbox+\dp\tkbox+16pt\relax}% Inhalt plus Abstaende im Kasten
  \ifx\tkplatz\@empty
    \ifdim\tkhoehe<\teilkastenmax\Needspace{\tkhoehe}\else\Needspace{8\baselineskip}\fi
  \else
    \Needspace{\tkplatz}% Mindestplatz explizit vorgegeben
  \fi
  \IfBooleanT{\tkstern}{\nopagebreak\vspace{-\dimexpr\bigskipamount+0.5\baselineskip-\teilverbindung\relax}}% Stern (*): Kasten schliesst direkt an den vorherigen Kasten an (kein Abstand, gemeinsame Linie); der vorherige Kasten muss unmittelbar davor enden
  \IfBooleanTF{\tkstern}{\begin{tcolorbox}[teilkasten verbunden]}{\begin{tcolorbox}[teilkasten]}
    \tkredefs
    \teilaufgabe{\tkkopf}{\tkhinweis}#1%
  \end{tcolorbox}%
}
\NewDocumentEnvironment{teilaufgabekasten}{s O{} m m}{%
  \let\tkstern#1\def\tkplatz{#2}\def\tkkopf{#3}\def\tkhinweis{#4}%
  \Collect@Body\tkverarbeiten
}{}
\makeatother

% Zeichenbefehle fuer substrukturierte Aufgaben: aeusserer Rahmen (durchgehend ueber mehrere aneinander gesetzte Kaesten) und innerer Rahmen je Unterteil (4pt Abstand)
\newcommand{\ouverts}{\draw[line width=0.4pt] (frame.south west) -- (frame.north west) (frame.south east) -- (frame.north east) ([xshift=-\teilstreifenbreite]frame.south east) -- ([xshift=-\teilstreifenbreite]frame.north east);}
\newcommand{\outop}{\draw[line width=0.4pt] (frame.north west) -- (frame.north east);}
\newcommand{\oubottom}{\draw[line width=0.4pt] (frame.south west) -- (frame.south east);}
\newcommand{\ouinner}{\draw[line width=0.4pt] ([xshift=4pt,yshift=-4pt]frame.north west) rectangle ([xshift=-\teilstreifenbreite-4pt,yshift=4pt]frame.south east);}
\tcbset{
  unter basis/.style={enhanced, breakable, colback=white, frame hidden, sharp corners, boxrule=0pt, before skip=0pt, after skip=0pt, use color stack},
  unter kopf/.style={unter basis, left=8pt, right=\teilstreifenbreite+8pt, top=4pt, bottom=4pt,
    overlay unbroken={\ouverts\outop}, overlay first={\ouverts\outop\oubottom}, overlay middle={\ouverts\outop\oubottom}, overlay last={\ouverts\outop}},
  unter teil/.style={unter basis, left=8pt, right=\teilstreifenbreite+7pt, top=7pt, bottom=7pt,
    overlay unbroken={\ouverts\ouinner}, overlay first={\ouverts\ouinner\oubottom}, overlay middle={\ouverts\outop\ouinner\oubottom}, overlay last={\ouverts\outop\ouinner}},
  unter schluss/.style={unter basis, left=8pt, right=\teilstreifenbreite+8pt, top=0pt, bottom=0pt, boxsep=0pt,
    overlay={\ouverts\oubottom}},
  unter oeffnung/.style={unter basis, left=8pt, right=\teilstreifenbreite+8pt, top=0pt, bottom=0pt, boxsep=0pt,
    overlay={\ouverts\outop}}
}
% Substrukturierte Teilaufgabe: Kasten mit Ueberschrift und darunter je ein umbrechbarer Kasten pro Unterteil (i., ii., ...)
% Die Kaesten werden nicht ineinander verschachtelt (umbrechbare Kaesten koennen nicht in umbrechbaren Kaesten stehen), sondern direkt aneinander gesetzt
\newcounter{unteraufgabe}
\newlength{\unterlabelbreite}
\setlength{\unterlabelbreite}{0.8cm}
\newlength{\unterrest}
\newlength{\unterstueck}
\newlength{\untertextbreite}
\newsavebox{\unterbox}
% Leerraum in Stuecken von 1.5 Zeilen als unsichtbare Boxen (Glue am Seitenumbruch wuerde komplett verworfen, Boxen bleiben erhalten, der Unterteil behaelt so seine Hoehe)
\newcommand{\unterleerbox}[1]{\par\nointerlineskip\hbox{\vrule height #1 depth 0pt width 0pt}}
\newcommand{\unterplatz}{\setlength{\unterstueck}{1.5\baselineskip}%
  \loop\ifdim\unterrest>\unterstueck\unterleerbox{\unterstueck}\addtolength{\unterrest}{-\unterstueck}\repeat
  \ifdim\unterrest>0pt\unterleerbox{\unterrest}\fi\par}
\newcommand{\unterpunktewert}{0} % Punkte des aktuellen Unterteils (20-faches), wird aus den \punkte im Unterteil bestimmt
\newcommand{\unterteila}[2]{\noindent\hangindent=\unterlabelbreite\hangafter=1\opt{2}{\rlap{\hspace*{\dimexpr\linewidth+7pt+3mm\relax}\textnormal{\textcolor{red}{\small\SI{\xintPFloat{\unterpunktewert/20}}{}\,P.}}}}\hbox to \unterlabelbreite{\textit{\roman{unteraufgabe}.}\hfil}\ignorespaces #1\par
  \opt{1,2}{\medskip \textcolor{solutioncolor}{#2}\par}}

% Aeusserer Rahmen ohne Hoehe: Abschluss (unterer Rand) bzw. Oeffnung (oberer Rand)
\newcommand{\unterschluss}{\begin{tcolorbox}[unter schluss]\kern0pt\end{tcolorbox}}
\newcommand{\unteroeffnung}{\begin{tcolorbox}[unter oeffnung]\kern0pt\end{tcolorbox}}
% Seitenumbruch zwischen zwei Unterteilen: aeusseren Rahmen auf der alten Seite schliessen und auf der neuen oeffnen
\newcommand{\unterumbruch}{\unterschluss\newpage\unteroeffnung}
% Passt der Anfang des naechsten Unterteils (mind. \untermindest) nicht mehr auf die Seite, wird umgebrochen
\newlength{\untermindest}
\setlength{\untermindest}{5\baselineskip}
% [Hoehe] (Mindesthoehe des Unterteils, Standard 3cm), 1: Aufgabenstellung, 2: Musterloesung (nur Versionen 1 und 2); Punkte wie ueberall mit \punkte{} in Aufgabenstellung oder Loesung
% Der Inhalt wird zum Ausmessen (Hoehe, Punkte) einmal in eine Box gesetzt; die Punktzaehler werden danach zurueckgesetzt und beim eigentlichen Satz neu gezaehlt
\NewDocumentCommand{\unteraufgabe}{O{3cm} m m}{%
  \stepcounter{unteraufgabe}%
  \edef\untersicherung{\themulteilaufpunkt}\renewcommand{\unterpunktewert}{0}%
  \setlength{\untertextbreite}{\dimexpr\linewidth-\teilstreifenbreite-15pt\relax}%
  \sbox{\unterbox}{\vbox{\hsize=\untertextbreite\linewidth=\untertextbreite\parindent=0pt\relax\unterteila{#2}{#3}}}%
  \edef\unterpunktewert{\the\numexpr\value{multeilaufpunkt}-\untersicherung\relax}%
  \setcounter{multeilaufpunkt}{\untersicherung}%
  \setlength{\unterrest}{\dimexpr#1-\ht\unterbox-\dp\unterbox-14pt\relax}%
  \ifdim\unterrest<0pt\setlength{\unterrest}{0pt}\fi
  \par\ifdim\dimexpr\pagegoal-\pagetotal\relax<\untermindest\unterumbruch\fi
  \begin{tcolorbox}[unter teil]
    \unterteila{#2}{#3}%
    \unterplatz
  \end{tcolorbox}%
  \addtocounter{mulaufgabenpunkte}{\themulteilaufpunkt}\setcounter{multeilaufpunkt}{0}%
}

% Umgebung [Mindestplatz]{Text}{Hinweis}: Ueberschrift der Teilaufgabe im Kasten, darunter die Unterteile (\unteraufgabe)
\NewDocumentEnvironment{unteraufgaben}{O{8\baselineskip} m m}{%
  \setcounter{unteraufgabe}{0}%
  \Needspace{#1}%
  \begin{tcolorbox}[unter kopf]
    \teilaufgabe{#2}{#3}%
  \end{tcolorbox}%
}{\unterschluss\par\bigskip}

%Beginn und Ende
\newcommand{\aufgabenanfang}{\begingroup\section{\tasktitle \texorpdfstring{\hfill \opt{rd1,rd2}{\SI{\taskpoints}{Punkte}}\opt{rd3,rd4}{\SI{\taskweight}{\percent}}}{}}\opt{2}{\opt{rd3,rd4}{\marginpar{\textcolor{red}{\taskpoints\,P.}}}}}

\newcommand{\aufgabenende}{\opt{2}{\ifthenelse{\equal{\xintPFloat{\themulaufgabenpunkte/20}}{\taskpoints}}{}{\todo[inline]{Gesamtpunktzahl passt nicht zur Summe der Teilaufgaben, derzeitige Summe:~\xintPFloat{\themulaufgabenpunkte/20}}}}\endgroup\setcounter{mulaufgabenpunkte}{0}\setcounter{multeilaufpunkt}{0}\restartlist{enumerate}\clearpage}

%Multiple-Choice-Design
\newcommand{\quadrat}{
  \begin{tikzpicture}
    \draw (0, 0) rectangle ++(0.25,0.25);
    \draw[color=white,opacity=0] (0,0.385) -- (0.25,0.385);
  \end{tikzpicture}} %MC-Quadrat
\newcommand{\quadratkor}{
  \begin{tikzpicture}
    \draw (0, 0) rectangle ++(0.25,0.25);
    \draw[color=white,opacity=0] (0,0.385) -- (0.25,0.385);
    \draw[color=solutioncolor, ultra thick] (0.00,0.00) -- (0.25,0.25);
    \draw[color=solutioncolor, ultra thick] (0.00,0.25) -- (0.25,0.00);
  \end{tikzpicture}}
\newcommand{\quadratkorr}{\opt{0}{\quadrat}\opt{1,2}{\quadratkor}}

\newcommand{\checklinestart}{%test to check if new line, if not: \par new line
  \ifhmode
    \ifdim\lastskip=0pt
    \else
      \par
    \fi
  \else
  \fi
}


\newlength{\mcw} % Breite der MC-/Sortiertabellen: Textbreite, in teilaufgabekasten wie die Antwortkaesten (inkl. Ueberstand)
\newlength{\cellwidth} % Breite der Spalten in MC-/Sortiertabellen: Textbreite minus Breite der Tabelle (bestimmt durch Anzahl Spalten) minus Breite der ersten Spalten (pro MC berechnet)
\newcommand{\mcsetup}{\setlength{\mcw}{\dimexpr\linewidth+2\kastenueberstand\relax}}
\newcommand{\MC}[6]{{
\checklinestart
\mcsetup
\setlength{\tabcolsep}{0.004\textwidth}
\setlength{\cellwidth}{\dimexpr(\mcw-10\tabcolsep-6\arrayrulewidth)/5\relax}
\begin{spacing}{1.2} 
  \noindent\hspace*{-\kastenueberstand}\begin{tabular}{|C{\cellwidth}|C{\cellwidth}|C{\cellwidth}|C{\cellwidth}|C{\cellwidth}|}\hline
    #1                                                                                & #2                                                                                & #3                                                                                & #4                                                                                & #5                                                                                \\\hline
    \substring[q]{#6}{1}{1}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} & \substring[q]{#6}{2}{2}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} & \substring[q]{#6}{3}{3}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} & \substring[q]{#6}{4}{4}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} & \substring[q]{#6}{5}{5}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} \\\hline
  \end{tabular}
  \end{spacing}
  }\punkteausgabe}
\newcommand{\MCrf}[6]{{
  \checklinestart
  \mcsetup\setlength{\tabcolsep}{0.004\mcw}%
  \setlength{\cellwidth}{\dimexpr(\mcw-1.1cm-12\tabcolsep-7\arrayrulewidth)/5\relax}
  \begin{spacing}{1.2}
  \noindent\hspace*{-\kastenueberstand}\begin{tabular}{|C{1.1cm}|C{\cellwidth}|C{\cellwidth}|C{\cellwidth}|C{\cellwidth}|C{\cellwidth}|}\hline
    & #1                                                                                & #2                                                                                & #3                                                                                & #4                                                                                & #5                                                                                \\\hline
    richtig & \substring[q]{#6}{1}{1}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} & \substring[q]{#6}{2}{2}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} & \substring[q]{#6}{3}{3}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} & \substring[q]{#6}{4}{4}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} & \substring[q]{#6}{5}{5}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} \\\hline
    falsch  & \substring[q]{#6}{1}{1}\ifthenelse{\equal{\thestring}{x}}{\quadrat}{\quadratkorr} & \substring[q]{#6}{2}{2}\ifthenelse{\equal{\thestring}{x}}{\quadrat}{\quadratkorr} & \substring[q]{#6}{3}{3}\ifthenelse{\equal{\thestring}{x}}{\quadrat}{\quadratkorr} & \substring[q]{#6}{4}{4}\ifthenelse{\equal{\thestring}{x}}{\quadrat}{\quadratkorr} & \substring[q]{#6}{5}{5}\ifthenelse{\equal{\thestring}{x}}{\quadrat}{\quadratkorr} \\\hline
  \end{tabular}
  \end{spacing}
  }
  \punkteausgabe
}

%MC in der vertikalen Form
\newcommand{\mctype}{0}

\newcommand{\MCvAnfang}{
  \renewcommand{\mctype}{0}\mcsetup%
  \setlength{\cellwidth}{\dimexpr\mcw-0.6cm-4\tabcolsep-3\arrayrulewidth\relax}
  \begin{spacing}{1.2}\noindent\hspace*{-\kastenueberstand}\begin{tabular}{|C{0.6cm}|L{\cellwidth}|}\hline
}

\newcommand{\MCvrfAnfang}{
  \renewcommand{\mctype}{1}\mcsetup
  \setlength{\cellwidth}{\dimexpr\mcw-2.2cm-6\tabcolsep-4\arrayrulewidth\relax}
  \begin{spacing}{1.2}\noindent\hspace*{-\kastenueberstand}\begin{tabular}{|C{1.1cm}|C{1.1cm}|L{\cellwidth}|}\hline richtig & falsch & \\\hline
}

\newcommand{\MCvUmbruch}{
  \end{tabular}
  \end{spacing}\newpage
  \renewcommand{\mctype}{0}\mcsetup%
  \setlength{\cellwidth}{\dimexpr\mcw-0.6cm-4\tabcolsep-3\arrayrulewidth\relax}
  \begin{spacing}{1.2}\noindent\hspace*{-\kastenueberstand}\begin{tabular}{|C{0.6cm}|L{\cellwidth}|}\hline
}

\newcommand{\MCvrfUmbruch}{
  \end{tabular}
  \end{spacing}\newpage
  \renewcommand{\mctype}{1}\mcsetup
  \setlength{\cellwidth}{\dimexpr\mcw-2.2cm-6\tabcolsep-4\arrayrulewidth\relax}
  \begin{spacing}{1.2}\noindent\hspace*{-\kastenueberstand}\begin{tabular}{|C{1.1cm}|C{1.1cm}|L{\cellwidth}|}\hline richtig & falsch & \\\hline
}

\newcommand{\MCvEnde}{
  \end{tabular}
  \end{spacing}
  \punkteausgabe
}

\newcommand{\MCvrfEnde}{
  \end{tabular}
  \end{spacing}
  \punkteausgabe
}

\newcommand{\MCv}[2]{
  \ifthenelse{\equal{\mctype}{0}}{
    \ifthenelse{\equal{#1}{x}}{\quadratkorr}{\quadrat}
  }{}
  \ifthenelse{\equal{\mctype}{1}}{
    \ifthenelse{\equal{#1}{x}}{\quadratkorr & \quadrat}{\quadrat & \quadratkorr}
  }{}
  & #2 \\\hline
}
%Multiple Sort mit Kästen ähnlich zu MC, aber keine Kreuze sondern Reihenfolge
\newcommand{\MSort}[6]{{
    \mcsetup\setlength{\tabcolsep}{0.004\mcw}%
    \setlength{\cellwidth}{\dimexpr(\mcw-10\tabcolsep-6\arrayrulewidth)/5\relax}
    \begin{spacing}{1.2}
    \begin{tabular}{|C{\cellwidth}|C{\cellwidth}|C{\cellwidth}|C{\cellwidth}|C{\cellwidth}|}\hline
    #1                              & #2                              & #3                              & #4                              & #5                              \\\hline
    \opt{1,2}{\textcolor{solutioncolor}{\substring{#6}{1}{1}}} & \opt{1,2}{\textcolor{solutioncolor}{\substring{#6}{2}{2}}} & \opt{1,2}{\textcolor{solutioncolor}{\substring{#6}{3}{3}}} & \opt{1,2}{\textcolor{solutioncolor}{\substring{#6}{4}{4}}} & \opt{1,2}{\textcolor{solutioncolor}{\substring{#6}{5}{5}}} \\\hline
    \end{tabular} 
    \end{spacing}
  }
  \punkteausgabe
}

%MCdrei; Horizontal mit drei Ankreuzmöglichkeiten statt 5 
\newcommand{\MCdrei}[4]{
\checklinestart

\setlength{\tabcolsep}{0.004\textwidth}
\mcsetup\setlength{\cellwidth}{\dimexpr(\mcw-6\tabcolsep-4\arrayrulewidth)/3\relax}
  \begin{spacing}{1.2}
  \begin{tabular}{|C{\cellwidth}|C{\cellwidth}|C{\cellwidth}|}\hline
    #1                                                                                & #2                                                                                & #3                                                                                 \\\hline
    \substring[q]{#4}{1}{1}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} & \substring[q]{#4}{2}{2}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} & \substring[q]{#4}{3}{3}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} \\\hline
  \end{tabular}
  \end{spacing}\punkteausgabe}

\newcommand{\MCrfdrei}[4]{{
\checklinestart
  \setlength{\tabcolsep}{0.004\textwidth}
  \mcsetup\setlength{\cellwidth}{\dimexpr(\mcw-1.1cm-8\tabcolsep-5\arrayrulewidth)/3\relax}
  \begin{spacing}{1.2}\begin{tabular}{|C{1.1cm}|C{\cellwidth}|C{\cellwidth}|C{\cellwidth}|}
  \hline
    & #1                                                                                & #2                                                                                & #3                                           \\\hline
    richtig & \substring[q]{#4}{1}{1}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} & \substring[q]{#4}{2}{2}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat} & \substring[q]{#4}{3}{3}\ifthenelse{\equal{\thestring}{x}}{\quadratkorr}{\quadrat}  \\\hline
    falsch  & \substring[q]{#4}{1}{1}\ifthenelse{\equal{\thestring}{x}}{\quadrat}{\quadratkorr} & \substring[q]{#4}{2}{2}\ifthenelse{\equal{\thestring}{x}}{\quadrat}{\quadratkorr} & \substring[q]{#4}{3}{3}\ifthenelse{\equal{\thestring}{x}}{\quadrat}{\quadratkorr}  \\\hline
  \end{tabular}
\end{spacing}}
  \punkteausgabe
}





%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%




% Redifine \section to fullfill IChO-style
\makeatletter
\let\latex@@thesection\thesection
\newcommand{\padwithzero}{0}
\renewcommand{\thesection}{Aufgabe \round\,--\,\ifnum\c@section<10\relax\padwithzero\fi\latex@@thesection}
%\newcount\dummycntr
\makeatother

%count floats within section
\counterwithin{figure}{section} %for correct hyperref, but would give "Abbildung Aufgabe 3-18.1:"
\counterwithin{equation}{section}
\counterwithin{table}{section}
\AtBeginDocument{\counterwithin{scheme}{section}}
\renewcommand{\thefigure}{\arabic{section}.\arabic{figure}} %for wanted number format
\renewcommand{\thetable}{\arabic{section}.\arabic{table}}
\renewcommand{\theequation}{\arabic{section}.\arabic{equation}}
\AtBeginDocument{\renewcommand{\thescheme}{\arabic{section}.\arabic{scheme}}}

%Others
\newcommand{\lstandardstate}{^{\text{\normalsize\standardstate}}}
\newcommand{\strich}{{\small{}$^\prime$}}
\newcommand{\dd}[3][]{\ensuremath{\frac{\mathrm{d}^{#1} #2}{\mathrm{d} #3^{#1}}}} %vereinfachtes schreiben von Ableitungen mit \dd[2]{c_i}{t}
\renewcommand{\pH}{\ensuremath{\mathrm{pH}}}
\renewcommand{\pOH}{\ensuremath{\mathrm{pOH}}}
\newcommand{\pKs}{\ensuremath{\mathrm{p}K_{\mathrm{S}}}}
\renewcommand{\pKb}{\ensuremath{\mathrm{p}K_{\mathrm{B}}}}
\newcommand{\pKw}{\ensuremath{\mathrm{p}K_{\mathrm{W}}}}
\newcommand{\pKl}{\ensuremath{\mathrm{p}K_{\mathrm{L}}}}


%Serienbrief
\def\chopline#1;#2;#3;#4 \\
{
  \def\suscode{#1}
  \def\susbl{#2}
  \def\suslastname{#3}
  \def\susfirstname{#4}
}
\newif\ifmore \moretrue

%Datei lesen fuer PSE; darf nicht in Loop sein
\newread\linereader

%  Laengenformatierungen / Header / Footer
% =========================================
\RequirePackage{setspace}
% \setlength{\linespread}{1.2}   % Seperation betweeen lines
\setlength{\parindent}{0pt}   % Absaetze nicht einruecken
\setlength{\parskip}{1.5ex plus0.5ex minus0.5ex}   % Absatzabstand
%  \makeatletter  % have normal \parskip also in minipage environment; rausgenommen da es QR-Codes zerschiesst
%    \newcommand{\@minipagerestore}{\setlength{\parskip}{1.5ex plus0.5ex minus0.5ex}}
%  \makeatother
\RedeclareSectionCommands[beforeskip=0em,afterskip=\parskip]
{section} % spacing before and after heading
\RedeclareSectionCommands[beforeskip=0em,afterskip=0.01em]
{subsection,subsubsection} % spacing before and after heading
\pagestyle{scrheadings}
\clearpairofpagestyles

%Initialisierung der Variablen, damit beim Kompilieren von subfiles mit c1 keine Fehlermeldungen entstehen
\opt{c1}{
\def\suscode{Dummy}
\def\susbl{Dummy}
\def\susfirstname{Dummy}
\def\suslastname{Dummy}
}

% for use on plain paper; not different paper styles to avoid more switches then necessary
\def\qrcoderdzwei{\qrcode[height=1.5cm,level=Q]{\cyear, Runde\round, \opt{c0}{irgendwer}\opt{c1}{\suscode}, \opt{c0}{irgendwo}\opt{c1}{\susbl}, S.\thepage}}
\DeclareOption{plainpaper}{%

\opt{icho}{
  \setlength{\textwidth}{168mm}%
  \setlength{\textheight}{249mm}%
  \setlength{\oddsidemargin}{-3mm}%
  \setlength{\evensidemargin}{-3mm}%
  \setlength{\topmargin}{-58.35pt}%
  \setlength{\headheight}{12pt}%
  \setlength{\headsep}{40pt}%
  \setlength{\footskip}{57pt}%
  \setlength{\footheight}{12pt}%
  \ihead[]{\normalfont{\textbf{\textcolor{white}{
        \opt{rd1}{IChO 1. Runde \cyear}
        \opt{rd2}{IChO 2. Runde \cyear}
        \opt{rd3}{IChO 3. Runde \cyear}
        \opt{rd4}{IChO 4. Runde \cyear}
        }}}}%
  \chead[]{\hspace*{-2cm}\normalfont{\textbf{\textcolor{white}{
        \opt{rd2,rd3}{Klausur\opt{1}{ -- L\"osung}\opt{2}{ -- Bewertung}}
        \opt{rd4}{\opt{ex1}{Theorie-Klausur}\opt{ex2}{Praxis-Klausur}\opt{1}{ -- L\"osung}\opt{2}{ -- Bewertung}}
        }}}}%
  \ohead[]{\parbox{0.33\textwidth}{\normalfont{\textbf{\textcolor{white}{\vspace*{2pt}Sch\"ulercode: \opt{c0}{\hrulefill}\opt{c1}{\suscode}}}}}}
  \ofoot[]{\normalfont{\textbf{\textcolor{white}{\thepage~/ \pageref{TotPages}}}}}%
 
 \opt{s1}{\opt{rd2}{ %altes Design beibehalten, muss unter Beachtung der Maschinenlesbarkeit angepasst werden
    \setlength{\textwidth}{168mm}%
    \setlength{\textheight}{238mm}%
    \setlength{\oddsidemargin}{-3mm}%
    \setlength{\evensidemargin}{-3mm}%
    \setlength{\topmargin}{-17mm}%
    \setlength{\headheight}{48pt}%
    \setlength{\headsep}{12pt}%
    \setlength{\footheight}{40pt}%
    \addtokomafont{headsepline}{\color{ichoblue}}
    \KOMAoptions{headsepline=1pt:\textwidth}
    \ihead[]{\parbox{0.3\textwidth}{\includegraphics[height=15mm]{IChO_2011_Logo_newblue.eps}}\vspace*{1.5mm}}%
    \chead[]{\large \parbox{0.33\textwidth}{\centering\textbf{IChO 2. Runde \cyear}}}%
    \ohead[]{\setstretch{1.5} \normalsize \parbox{0.33\textwidth}{\hfill\qrcoderdzwei}}%
    \cfoot[]{\vspace{-4\baselineskip}\thepage~/ \pageref{TotPages}}%
    \ifoot[]{\vspace{-4\baselineskip}\qrcoderdzwei}
    \ofoot[]{\vspace{-4\baselineskip}\qrcoderdzwei}%
   }}
  }

  \opt{cds}{
    \setlength{\textwidth}{168mm}%
    \setlength{\textheight}{238mm}%
    \setlength{\oddsidemargin}{-3mm}%
    \setlength{\evensidemargin}{-3mm}%
    \setlength{\topmargin}{-13mm}%
    \setlength{\headheight}{60.8pt}%
    \opt{rd2}{\setlength{\headheight}{76.8pt}}%headheight zu kurz wenn 4 Zeilen in header, ist nur in 2. Rd cds der Fall
    \setlength{\headsep}{12pt}%
    \setlength{\footheight}{40pt}%
    \addtokomafont{headsepline}{\color{cdscolor}}
    \KOMAoptions{headsepline=1pt:\textwidth}
    %\renewcommand*{\familydefault}{\sfdefault}
    \ihead[]{\parbox{0.2\textwidth}{\includegraphics[height=18mm]{CDS_Logo_Map_verbessert.eps}}\vspace*{3mm}}%\opt{rd2}{\vspace*{1.5mm}}} -> war bei kleinerem Logo anscheinend notwendig
    \chead[]{\Large \vspace*{0mm} \parbox{0.6\textwidth}{
        \centering
        \opt{rd1}{\normalfont{\textbf{\glqq{}Chemie -- die stimmt!\grqq{}  \the\numexpr \cyear - 1 \relax /\cyear\\ \opt{0}{Aufgabenblatt}\opt{1}{L"osung}\opt{2}{Bewertung}\\ 1.Runde Klasse \klasse}}}
        \opt{rd2}{\normalfont{\textbf{\glqq{}Chemie -- die stimmt!\grqq{}  \the\numexpr \cyear - 1 \relax /\cyear\\ \opt{0}{Aufgabenblatt}\opt{1}{L"osung}\opt{2}{Bewertung}\\ 2. Runde \bundesland{}\\ Klasse \klasse}}}
        \opt{rd3}{\normalfont{\textbf{\glqq{}Chemie -- die stimmt!\grqq{}  \the\numexpr \cyear - 1 \relax /\cyear\\ \opt{0}{Aufgabenblatt}\opt{1}{L"osung}\opt{2}{Bewertung}\\ 3. Runde Klasse \klasse}}}
        \opt{rd4}{\normalfont{\textbf{\glqq{}Chemie -- die stimmt!\grqq{}  \the\numexpr \cyear - 1 \relax /\cyear\\\opt{ex1}{Theorie-Klausur}\opt{ex2}{Praxis-Klausur}\opt{1}{ -- L"osung}\opt{2}{ -- Bewertung}\\ 4. Runde Klasse \klasse}}}
    } \vspace*{4mm}}%
    \ohead[]{\setstretch{1.5} \normalsize \parbox{0.2\textwidth}{\opt{rd2,rd3,rd4}{\begin{flushright}\framebox[2.5cm]{\bfseries \the\numexpr \cyear - 2000 \relax \klasse -\opt{c1}{\suscode}\hfill}\end{flushright}}}}%
    \cfoot[]{\vspace{-4\baselineskip}\thepage~/ \pageref{TotPages}}%
  }
}

\ProcessOptions\relax

%Cooperate Design IChO
\opt{icho}{
\RequirePackage{background}
\backgroundsetup{angle = 0, opacity = \opt{s0}{1.0}\opt{s1}{0}, scale = 1,
   contents = {\includegraphics[width = \paperwidth]{IChO_Grafik_Kopf_Fuss_kurz.pdf}}}
}

%  Colors
% ===================
\definecolor{dgray}{rgb}{0.8,0.8,0.8}    % dark grey
\definecolor{mgray}{rgb}{0.85,0.85,0.85} % medium grey
\definecolor{lgray}{rgb}{0.9,0.9,0.9}    % light grey
\definecolor{ScOtextgrey}{RGB}{74,93,111}
\definecolor{ichoblue}{RGB}{0, 110, 168}
\definecolor{ichohighbrightblue}{RGB}{0, 183, 255}
\definecolor{ichobrightblue}{RGB}{7,126,189}
\definecolor{ichodarkblue}{RGB}{3,81,118}
\definecolor{ScOdarkblue}{RGB}{0,38,85}
\definecolor{ScObrightblue}{RGB}{25,75,245}
\definecolor{cdscolor}{RGB}{157, 45, 114}
\definecolor{fchocolor}{RGB}{157, 66, 117}
\definecolor{solutioncolor}{RGB}{0,0,255}

%  Labelling in lists
% ====================
\renewcommand{\labelenumi}{\alph{enumi})}
\renewcommand{\labelenumii}{\roman{enumii}.}
\renewcommand{\labelitemi}{$\bullet$}
\renewcommand{\figurename}{Abb.}

%  Gliederungsformate
% ====================
%\numberwithin{equation}{section}

\addtokomafont{section}{\opt{icho}{\color{ichoblue}}\opt{cds}{\color{cdscolor}}\large\fontseries{b}}
\addtokomafont{subsection}{\opt{icho}{\color{ichoblue}}\opt{cds}{\color{cdscolor}}\normalsize\fontseries{b}}
\addtokomafont{subsubsection}{\opt{icho}{\color{ichoblue}}\opt{cds}{\color{cdscolor}}\normalsize\fontseries{b}}
\setcapindent{0em} % no indentation in captions

\newcommand{\tasksection}[2][]{        %WOFUER? Alles von hier bis zu den label-countern irgendwo verwendet? Irgendwo bei ICHO oder CDS sinnvoll nutzbar?
  \renewcommand{\thesection}{Aufgabe \arabic{section}} %
  \section[#2]{#2 \hfill #1} %
  \renewcommand{\thesection}{\arabic{section}}}

\newcommand{\tasksectionnumbered}[3][]{ % tasksection with given tasknumber
  \renewcommand{\thesection}{Aufgabe #2} %
  \section[#3]{- #3 \hfill #1} %
  \renewcommand{\thesection}{\arabic{section}}}

\newenvironment{enumsec} % enumeration with section number included
% added \addtolength{\leftmargin}{4pt} to account for higher counter numbers 20170119
{\begin{list}%
  {\thesection.\alph{enumi})}%
  {\usecounter{enumi}\addtolength{\leftmargin}{6pt}\addtolength{\labelwidth}{26pt}\setlength{\topsep}{0pt}}}
{\end{list}}

\ifdefined\solutions
  \newcommand{\solnewpage}{\newpage}
  \newcommand{\tasknewpage}{\newpage}
\else
  \newcommand{\solnewpage}{} % prevents too many newpages when printed without solutions
  \newcommand{\tasknewpage}{\newpage $\,$ \newpage} % produce empty page in between tasks
\fi

\newcommand{\newpageorspace}{
  \ifdefined\solutions
    \newpage
  \else
    \vspace*{0.5cm}
  \fi
}

\newcounter{version} % Zur Versionsnachverfolgung
% \newcounter{hca}     % hilfscounter fuer Verweise auf andere label
% % setzen mit \setcounter{hca}{X} % obsolete
% \newcounter{hcb}     % hilfscounter fuer Verweise auf andere label
% \newcounter{hcc}     % hilfscounter fuer Verweise auf andere label
% \newcommand{\hclabela}{\alph{hca})}
% \newcommand{\hclabelb}{\alph{hcb})}
% \newcommand{\hclabelc}{\alph{hcc})}

%Boxen fuer Formelsammlung
\newcommand{\formulaboxframecolor}{black}
\opt{icho}{\renewcommand{\formulaboxframecolor}{ichoblue}}
\opt{cds}{\renewcommand{\formulaboxframecolor}{cdscolor}}
\newtcolorbox{formulabox}[1][]{
  colback=white,
  colframe=\formulaboxframecolor,
  coltitle=white,
  title={#1},
  sharp corners,
  boxrule=1pt,
  arc=0pt,
  outer arc=0pt,
  fonttitle=\bfseries
}

% Boxed Example environment %WOFUER?
%================================
% choice between
% framed package (problem with color changes in box)
% mdframed (no rounded corners without losing pictures) ***used here***
% tcolorbox (problem with color changes within box)

% \mdfsetup{linecolor=iphodark, linewidth=1pt, backgroundcolor=lgray, skipbelow=0pt}
% \newmdenv[]{exmplbox}
% \newmdenv[linecolor=black!80,backgroundcolor=white]{studsolbox} % ,frametitle=Lösung

% OC Boxen
%================================
%stabiler Ansatz
%Speichervariablen (Num: Nummer der Verbindung; Sol: Loesung; Con: Inhalt in Schuelerversion; In: Inhalt bei Selbstversion; Typ: Umschalter zwischen Standardformat und Selbstversion) und drei Zaehler leer definieren fuer spaetere Umdefinition
\newcommand{\ocnumone}{}
\newcommand{\ocnumtwo}{}
\newcommand{\ocnumthree}{}
\newcommand{\ocnumfour}{}
\newcommand{\ocnumfive}{}
\newcommand{\ocnumsix}{}
\newcommand{\ocnumseven}{}
\newcommand{\ocnumeight}{}
\newcommand{\ocnumnine}{}
\newcommand{\ocnumten}{}
\newcommand{\ocnumeleven}{}
\newcommand{\ocnumtwelve}{}
\newcommand{\ocnumthirteen}{}
\newcommand{\ocnumfourteen}{}
\newcommand{\ocnumfifteen}{}
\newcommand{\ocnumsixteen}{}
\newcommand{\ocnumseventeen}{}
\newcommand{\ocnumeighteen}{}
\newcommand{\ocnumnineteen}{}
\newcommand{\ocnumtwenty}{}
\newcommand{\ocsolone}{}
\newcommand{\ocsoltwo}{}
\newcommand{\ocsolthree}{}
\newcommand{\ocsolfour}{}
\newcommand{\ocsolfive}{}
\newcommand{\ocsolsix}{}
\newcommand{\ocsolseven}{}
\newcommand{\ocsoleight}{}
\newcommand{\ocsolnine}{}
\newcommand{\ocsolten}{}
\newcommand{\ocsoleleven}{}
\newcommand{\ocsoltwelve}{}
\newcommand{\ocsolthirteen}{}
\newcommand{\ocsolfourteen}{}
\newcommand{\ocsolfifteen}{}
\newcommand{\ocsolsixteen}{}
\newcommand{\ocsolseventeen}{}
\newcommand{\ocsoleighteen}{}
\newcommand{\ocsolnineteen}{}
\newcommand{\ocsoltwenty}{}
\newcommand{\occonone}{}
\newcommand{\occontwo}{}
\newcommand{\occonthree}{}
\newcommand{\occonfour}{}
\newcommand{\occonfive}{}
\newcommand{\occonsix}{}
\newcommand{\occonseven}{}
\newcommand{\occoneight}{}
\newcommand{\occonnine}{}
\newcommand{\occonten}{}
\newcommand{\occoneleven}{}
\newcommand{\occontwelve}{}
\newcommand{\occonthirteen}{}
\newcommand{\occonfourteen}{}
\newcommand{\occonfifteen}{}
\newcommand{\occonsixteen}{}
\newcommand{\occonseventeen}{}
\newcommand{\occoneighteen}{}
\newcommand{\occonnineteen}{}
\newcommand{\occontwenty}{}
\newcommand{\ocinone}{}
\newcommand{\ocintwo}{}
\newcommand{\ocinthree}{}
\newcommand{\ocinfour}{}
\newcommand{\ocinfive}{}
\newcommand{\ocinsix}{}
\newcommand{\ocinseven}{}
\newcommand{\ocineight}{}
\newcommand{\ocinnine}{}
\newcommand{\ocinten}{}
\newcommand{\ocineleven}{}
\newcommand{\ocintwelve}{}
\newcommand{\ocinthirteen}{}
\newcommand{\ocinfourteen}{}
\newcommand{\ocinfifteen}{}
\newcommand{\ocinsixteen}{}
\newcommand{\ocinseventeen}{}
\newcommand{\ocineighteen}{}
\newcommand{\ocinnineteen}{}
\newcommand{\ocintwenty}{}
\newcommand{\octypone}{0}
\newcommand{\octyptwo}{0}
\newcommand{\octypthree}{0}
\newcommand{\octypfour}{0}
\newcommand{\octypfive}{0}
\newcommand{\octypsix}{0}
\newcommand{\octypseven}{0}
\newcommand{\octypeight}{0}
\newcommand{\octypnine}{0}
\newcommand{\octypten}{0}
\newcommand{\octypeleven}{0}
\newcommand{\octyptwelve}{0}
\newcommand{\octypthirteen}{0}
\newcommand{\octypfourteen}{0}
\newcommand{\octypfifteen}{0}
\newcommand{\octypsixteen}{0}
\newcommand{\octypseventeen}{0}
\newcommand{\octypeighteen}{0}
\newcommand{\octypnineteen}{0}
\newcommand{\octyptwenty}{0}
\newcommand{\oceingabehilf}{1} %zaehlt eingegebene Teilkasteninhalte
\newcommand{\ochilf}{1} %z\"ahlt Teilk\"asten
\FPset\ochsp{0} %merkt sich die bisherige H\"ohe des Gesamtkastens

%OC-Umgebung mit Zuruecksetzung aller Variablen (ausser octyp, da dies bei ueberschuessigem Kasten in naechster Aufgabe nicht zu Fehlausgabe fuehren kann)
\newcommand{\ocanfang}{\begin{tikzpicture}\FPset\ochsp{0}}
    \newcommand{\ocumbruch}{\end{tikzpicture}\marginpar{\vspace*{1mm}\ch{n>}}\newpage\begin{tikzpicture}}
    \newcommand{\ocende}{\end{tikzpicture}\punkteausgabeNoBreak
  \grenewcommand{\ochilf}{1} %globale Zuruecksetzung, falls OC-Kasten in einer weiteren Umgebung drin
  \grenewcommand{\oceingabehilf}{1} %ohne Globale Definition des Inhalts werden nur die OC-Kaesten einer Aufgabe erhalten und in folgenden Aufgaben bleiben sie leer
  \grenewcommand{\ocnumone}{}
  \grenewcommand{\ocnumtwo}{}
  \grenewcommand{\ocnumthree}{}
  \grenewcommand{\ocnumfour}{}
  \grenewcommand{\ocnumfive}{}
  \grenewcommand{\ocnumsix}{}
  \grenewcommand{\ocnumseven}{}
  \grenewcommand{\ocnumeight}{}
  \grenewcommand{\ocnumnine}{}
  \grenewcommand{\ocnumten}{}
  \grenewcommand{\ocnumeleven}{}
  \grenewcommand{\ocnumtwelve}{}
  \grenewcommand{\ocnumthirteen}{}
  \grenewcommand{\ocnumfourteen}{}
  \grenewcommand{\ocnumfifteen}{}
  \grenewcommand{\ocnumsixteen}{}
  \grenewcommand{\ocnumseventeen}{}
  \grenewcommand{\ocnumeighteen}{}
  \grenewcommand{\ocnumnineteen}{}
  \grenewcommand{\ocnumtwenty}{}
  \grenewcommand{\ocsolone}{}
  \grenewcommand{\ocsoltwo}{}
  \grenewcommand{\ocsolthree}{}
  \grenewcommand{\ocsolfour}{}
  \grenewcommand{\ocsolfive}{}
  \grenewcommand{\ocsolsix}{}
  \grenewcommand{\ocsolseven}{}
  \grenewcommand{\ocsoleight}{}
  \grenewcommand{\ocsolnine}{}
  \grenewcommand{\ocsolten}{}
  \grenewcommand{\ocsoleleven}{}
  \grenewcommand{\ocsoltwelve}{}
  \grenewcommand{\ocsolthirteen}{}
  \grenewcommand{\ocsolfourteen}{}
  \grenewcommand{\ocsolfifteen}{}
  \grenewcommand{\ocsolsixteen}{}
  \grenewcommand{\ocsolseventeen}{}
  \grenewcommand{\ocsoleighteen}{}
  \grenewcommand{\ocsolnineteen}{}
  \grenewcommand{\ocsoltwenty}{}
  \grenewcommand{\occonone}{}
  \grenewcommand{\occontwo}{}
  \grenewcommand{\occonthree}{}
  \grenewcommand{\occonfour}{}
  \grenewcommand{\occonfive}{}
  \grenewcommand{\occonsix}{}
  \grenewcommand{\occonseven}{}
  \grenewcommand{\occoneight}{}
  \grenewcommand{\occonnine}{}
  \grenewcommand{\occonten}{}
  \grenewcommand{\occoneleven}{}
  \grenewcommand{\occontwelve}{}
  \grenewcommand{\occonthirteen}{}
  \grenewcommand{\occonfourteen}{}
  \grenewcommand{\occonfifteen}{}
  \grenewcommand{\occonsixteen}{}
  \grenewcommand{\occonseventeen}{}
  \grenewcommand{\occoneighteen}{}
  \grenewcommand{\occonnineteen}{}
  \grenewcommand{\occontwenty}{}
  \grenewcommand{\ocinone}{}
  \grenewcommand{\ocintwo}{}
  \grenewcommand{\ocinthree}{}
  \grenewcommand{\ocinfour}{}
  \grenewcommand{\ocinfive}{}
  \grenewcommand{\ocinsix}{}
  \grenewcommand{\ocinseven}{}
  \grenewcommand{\ocineight}{}
  \grenewcommand{\ocinnine}{}
  \grenewcommand{\ocinten}{}
  \grenewcommand{\ocineleven}{}
  \grenewcommand{\ocintwelve}{}
  \grenewcommand{\ocinthirteen}{}
  \grenewcommand{\ocinfourteen}{}
  \grenewcommand{\ocinfifteen}{}
  \grenewcommand{\ocinsixteen}{}
  \grenewcommand{\ocinseventeen}{}
  \grenewcommand{\ocineighteen}{}
  \grenewcommand{\ocinnineteen}{}
    \grenewcommand{\ocintwenty}{}
}

%Eingabe der Werte/Inhalte fuer oben initialisierte und von \ocinhalt aufgerufene Variablen, wobei \oceingabehilf hochzaehlt und Werte dem nächsten freien Variablensatz zuweist:

% 
\newcommand{\oc}[3]{
    \ifthenelse{\equal{\oceingabehilf}{1}}{\grenewcommand{\octypone}{0}\grenewcommand{\ocnumone}{#1}\grenewcommand{\ocsolone}{\begin{center}#2\end{center}}\grenewcommand{\occonone}{#3}\grenewcommand{\oceingabehilf}{2}}
    {\ifthenelse{\equal{\oceingabehilf}{2}}{\grenewcommand{\octyptwo}{0}\grenewcommand{\ocnumtwo}{#1}\grenewcommand{\ocsoltwo}{\begin{center}#2\end{center}}\grenewcommand{\occontwo}{#3}\grenewcommand{\oceingabehilf}{3}}
        {\ifthenelse{\equal{\oceingabehilf}{3}}{\grenewcommand{\octypthree}{0}\grenewcommand{\ocnumthree}{#1}\grenewcommand{\ocsolthree}{\begin{center}#2\end{center}}\grenewcommand{\occonthree}{#3}\grenewcommand{\oceingabehilf}{4}}
            {\ifthenelse{\equal{\oceingabehilf}{4}}{\grenewcommand{\octypfour}{0}\grenewcommand{\ocnumfour}{#1}\grenewcommand{\ocsolfour}{\begin{center}#2\end{center}}\grenewcommand{\occonfour}{#3}\grenewcommand{\oceingabehilf}{5}}
                {\ifthenelse{\equal{\oceingabehilf}{5}}{\grenewcommand{\octypfive}{0}\grenewcommand{\ocnumfive}{#1}\grenewcommand{\ocsolfive}{\begin{center}#2\end{center}}\grenewcommand{\occonfive}{#3}\grenewcommand{\oceingabehilf}{6}}
                    {\ifthenelse{\equal{\oceingabehilf}{6}}{\grenewcommand{\octypsix}{0}\grenewcommand{\ocnumsix}{#1}\grenewcommand{\ocsolsix}{\begin{center}#2\end{center}}\grenewcommand{\occonsix}{#3}\grenewcommand{\oceingabehilf}{7}}
                        {\ifthenelse{\equal{\oceingabehilf}{7}}{\grenewcommand{\octypseven}{0}\grenewcommand{\ocnumseven}{#1}\grenewcommand{\ocsolseven}{\begin{center}#2\end{center}}\grenewcommand{\occonseven}{#3}\grenewcommand{\oceingabehilf}{8}}
                            {\ifthenelse{\equal{\oceingabehilf}{8}}{\grenewcommand{\octypeight}{0}\grenewcommand{\ocnumeight}{#1}\grenewcommand{\ocsoleight}{\begin{center}#2\end{center}}\grenewcommand{\occoneight}{#3}\grenewcommand{\oceingabehilf}{9}}
                                {\ifthenelse{\equal{\oceingabehilf}{9}}{\grenewcommand{\octypnine}{0}\grenewcommand{\ocnumnine}{#1}\grenewcommand{\ocsolnine}{\begin{center}#2\end{center}}\grenewcommand{\occonnine}{#3}\grenewcommand{\oceingabehilf}{10}}
                                    {\ifthenelse{\equal{\oceingabehilf}{10}}{\grenewcommand{\octypten}{0}\grenewcommand{\ocnumten}{#1}\grenewcommand{\ocsolten}{\begin{center}#2\end{center}}\grenewcommand{\occonten}{#3}\grenewcommand{\oceingabehilf}{11}}
                                        {\ifthenelse{\equal{\oceingabehilf}{11}}{\grenewcommand{\octypeleven}{0}\grenewcommand{\ocnumeleven}{#1}\grenewcommand{\ocsoleleven}{\begin{center}#2\end{center}}\grenewcommand{\occoneleven}{#3}\grenewcommand{\oceingabehilf}{12}}
                                            {\ifthenelse{\equal{\oceingabehilf}{12}}{\grenewcommand{\octyptwelve}{0}\grenewcommand{\ocnumtwelve}{#1}\grenewcommand{\ocsoltwelve}{\begin{center}#2\end{center}}\grenewcommand{\occontwelve}{#3}\grenewcommand{\oceingabehilf}{13}}
                                                {\ifthenelse{\equal{\oceingabehilf}{13}}{\grenewcommand{\octypthirteen}{0}\grenewcommand{\ocnumthirteen}{#1}\grenewcommand{\ocsolthirteen}{\begin{center}#2\end{center}}\grenewcommand{\occonthirteen}{#3}\grenewcommand{\oceingabehilf}{14}}
                                                    {\ifthenelse{\equal{\oceingabehilf}{14}}{\grenewcommand{\octypfourteen}{0}\grenewcommand{\ocnumfourteen}{#1}\grenewcommand{\ocsolfourteen}{\begin{center}#2\end{center}}\grenewcommand{\occonfourteen}{#3}\grenewcommand{\oceingabehilf}{15}}
                                                        {\ifthenelse{\equal{\oceingabehilf}{15}}{\grenewcommand{\octypfifteen}{0}\grenewcommand{\ocnumfifteen}{#1}\grenewcommand{\ocsolfifteen}{\begin{center}#2\end{center}}\grenewcommand{\occonfifteen}{#3}\grenewcommand{\oceingabehilf}{16}}
                                                            {\ifthenelse{\equal{\oceingabehilf}{16}}{\grenewcommand{\octypsixteen}{0}\grenewcommand{\ocnumsixteen}{#1}\grenewcommand{\ocsolsixteen}{\begin{center}#2\end{center}}\grenewcommand{\occonsixteen}{#3}\grenewcommand{\oceingabehilf}{17}}
                                                                {\ifthenelse{\equal{\oceingabehilf}{17}}{\grenewcommand{\octypseventeen}{0}\grenewcommand{\ocnumseventeen}{#1}\grenewcommand{\ocsolseventeen}{\begin{center}#2\end{center}}\grenewcommand{\occonseventeen}{#3}\grenewcommand{\oceingabehilf}{18}}
                                                                    {\ifthenelse{\equal{\oceingabehilf}{18}}{\grenewcommand{\octypeighteen}{0}\grenewcommand{\ocnumeighteen}{#1}\grenewcommand{\ocsoleighteen}{\begin{center}#2\end{center}}\grenewcommand{\occoneighteen}{#3}\grenewcommand{\oceingabehilf}{19}}
                                                                        {\ifthenelse{\equal{\oceingabehilf}{19}}{\grenewcommand{\octypnineteen}{0}\grenewcommand{\ocnumnineteen}{#1}\grenewcommand{\ocsolnineteen}{\begin{center}#2\end{center}}\grenewcommand{\occonnineteen}{#3}\grenewcommand{\oceingabehilf}{20}}
                                                                            {\ifthenelse{\equal{\oceingabehilf}{20}}{\grenewcommand{\octyptwenty}{0}\grenewcommand{\ocnumtwenty}{#1}\grenewcommand{\ocsoltwenty}{\begin{center}#2\end{center}}\grenewcommand{\occontwenty}{#3}\grenewcommand{\oceingabehilf}{21}}
                                                                                {}}}}}}}}}}}}}}}}}}}}
}

%Eingabebefehl, wenn Kasteninhalt selbst versioniert werden soll. Mit \oc mischbar
\newcommand{\ocselbst}[1]{
    \ifthenelse{\equal{\oceingabehilf}{1}}{\grenewcommand{\octypone}{1}\grenewcommand{\ocinone}{#1}\grenewcommand{\oceingabehilf}{2}}
    {\ifthenelse{\equal{\oceingabehilf}{2}}{\grenewcommand{\octyptwo}{1}\grenewcommand{\ocintwo}{#1}\grenewcommand{\oceingabehilf}{3}}
        {\ifthenelse{\equal{\oceingabehilf}{3}}{\grenewcommand{\octypthree}{1}\grenewcommand{\ocinthree}{#1}\grenewcommand{\oceingabehilf}{4}}
            {\ifthenelse{\equal{\oceingabehilf}{4}}{\grenewcommand{\octypfour}{1}\grenewcommand{\ocinfour}{#1}\grenewcommand{\oceingabehilf}{5}}
                {\ifthenelse{\equal{\oceingabehilf}{5}}{\grenewcommand{\octypfive}{1}\grenewcommand{\ocinfive}{#1}\grenewcommand{\oceingabehilf}{6}}
                    {\ifthenelse{\equal{\oceingabehilf}{6}}{\grenewcommand{\octypsix}{1}\grenewcommand{\ocinsix}{#1}\grenewcommand{\oceingabehilf}{7}}
                        {\ifthenelse{\equal{\oceingabehilf}{7}}{\grenewcommand{\octypseven}{1}\grenewcommand{\ocinseven}{#1}\grenewcommand{\oceingabehilf}{8}}
                            {\ifthenelse{\equal{\oceingabehilf}{8}}{\grenewcommand{\octypeight}{1}\grenewcommand{\ocineight}{#1}\grenewcommand{\oceingabehilf}{9}}
                                {\ifthenelse{\equal{\oceingabehilf}{9}}{\grenewcommand{\octypnine}{1}\grenewcommand{\ocinnine}{#1}\grenewcommand{\oceingabehilf}{10}}
                                    {\ifthenelse{\equal{\oceingabehilf}{10}}{\grenewcommand{\octypten}{1}\grenewcommand{\ocinten}{#1}\grenewcommand{\oceingabehilf}{11}}
                                        {\ifthenelse{\equal{\oceingabehilf}{11}}{\grenewcommand{\octypeleven}{1}\grenewcommand{\ocineleven}{#1}\grenewcommand{\oceingabehilf}{12}}
                                            {\ifthenelse{\equal{\oceingabehilf}{12}}{\grenewcommand{\octyptwelve}{1}\grenewcommand{\ocintwelve}{#1}\grenewcommand{\oceingabehilf}{13}}
                                                {\ifthenelse{\equal{\oceingabehilf}{13}}{\grenewcommand{\octypthirteen}{1}\grenewcommand{\ocinthirteen}{#1}\grenewcommand{\oceingabehilf}{14}}
                                                    {\ifthenelse{\equal{\oceingabehilf}{14}}{\grenewcommand{\octypfourteen}{1}\grenewcommand{\ocinfourteen}{#1}\grenewcommand{\oceingabehilf}{15}}
                                                        {\ifthenelse{\equal{\oceingabehilf}{15}}{\grenewcommand{\octypfifteen}{1}\grenewcommand{\ocinfifteen}{#1}\grenewcommand{\oceingabehilf}{16}}
                                                            {\ifthenelse{\equal{\oceingabehilf}{16}}{\grenewcommand{\octypsixteen}{1}\grenewcommand{\ocinsixteen}{#1}\grenewcommand{\oceingabehilf}{17}}
                                                                {\ifthenelse{\equal{\oceingabehilf}{17}}{\grenewcommand{\octypseventeen}{1}\grenewcommand{\ocinseventeen}{#1}\grenewcommand{\oceingabehilf}{18}}
                                                                    {\ifthenelse{\equal{\oceingabehilf}{18}}{\grenewcommand{\octypeighteen}{1}\grenewcommand{\ocineighteen}{#1}\grenewcommand{\oceingabehilf}{19}}
                                                                        {\ifthenelse{\equal{\oceingabehilf}{19}}{\grenewcommand{\octypnineteen}{1}\grenewcommand{\ocinnineteen}{#1}\grenewcommand{\oceingabehilf}{20}}
                                                                            {\ifthenelse{\equal{\oceingabehilf}{20}}{\grenewcommand{\octyptwenty}{1}\grenewcommand{\ocintwenty}{#1}\grenewcommand{\oceingabehilf}{21}}
                                                                                {}}}}}}}}}}}}}}}}}}}}
}

%Hilfsbefehl fuer \ockasten, gibt entsprechend der von \ochilf gezaehlten Teilkaesten den Inhalt des Variablensatzes fuer diesen Teilkasten zurueck



\newcommand{\ocinhalt}{
    \ifthenelse{\equal{\ochilf}{1}}{\ifthenelse{\equal{\octypone}{0}}{\textbf{\ocnumone}\opt{1,2}{\ocsolone}\opt{0}{\occonone}\grenewcommand{\ochilf}{2}}{\ifthenelse{\equal{\octypone}{1}}{\ocinone\grenewcommand{\ochilf}{2}}{}}}
    {\ifthenelse{\equal{\ochilf}{2}}{\ifthenelse{\equal{\octyptwo}{0}}{\textbf{\ocnumtwo}\opt{1,2}{\ocsoltwo}\opt{0}{\occontwo}\grenewcommand{\ochilf}{3}}{\ifthenelse{\equal{\octyptwo}{1}}{\ocintwo\grenewcommand{\ochilf}{3}}{}}}
        {\ifthenelse{\equal{\ochilf}{3}}{\ifthenelse{\equal{\octypthree}{0}}{\textbf{\ocnumthree}\opt{1,2}{\ocsolthree}\opt{0}{\occonthree}\grenewcommand{\ochilf}{4}}{\ifthenelse{\equal{\octypthree}{1}}{\ocinthree\grenewcommand{\ochilf}{4}}{}}}
            {\ifthenelse{\equal{\ochilf}{4}}{\ifthenelse{\equal{\octypfour}{0}}{\textbf{\ocnumfour}\opt{1,2}{\ocsolfour}\opt{0}{\occonfour}\grenewcommand{\ochilf}{5}}{\ifthenelse{\equal{\octypfour}{1}}{\ocinfour\grenewcommand{\ochilf}{5}}{}}}
                {\ifthenelse{\equal{\ochilf}{5}}{\ifthenelse{\equal{\octypfive}{0}}{\textbf{\ocnumfive}\opt{1,2}{\ocsolfive}\opt{0}{\occonfive}\grenewcommand{\ochilf}{6}}{\ifthenelse{\equal{\octypfive}{1}}{\ocinfive\grenewcommand{\ochilf}{6}}{}}}
                    {\ifthenelse{\equal{\ochilf}{6}}{\ifthenelse{\equal{\octypsix}{0}}{\textbf{\ocnumsix}\opt{1,2}{\ocsolsix}\opt{0}{\occonsix}\grenewcommand{\ochilf}{7}}{\ifthenelse{\equal{\octypsix}{1}}{\ocinsix\grenewcommand{\ochilf}{7}}{}}}
                        {\ifthenelse{\equal{\ochilf}{7}}{\ifthenelse{\equal{\octypseven}{0}}{\textbf{\ocnumseven}\opt{1,2}{\ocsolseven}\opt{0}{\occonseven}\grenewcommand{\ochilf}{8}}{\ifthenelse{\equal{\octypseven}{1}}{\ocinseven\grenewcommand{\ochilf}{8}}{}}}
                            {\ifthenelse{\equal{\ochilf}{8}}{\ifthenelse{\equal{\octypeight}{0}}{\textbf{\ocnumeight}\opt{1,2}{\ocsoleight}\opt{0}{\occoneight}\grenewcommand{\ochilf}{9}}{\ifthenelse{\equal{\octypeight}{1}}{\ocineight\grenewcommand{\ochilf}{9}}{}}}
                                {\ifthenelse{\equal{\ochilf}{9}}{\ifthenelse{\equal{\octypnine}{0}}{\textbf{\ocnumnine}\opt{1,2}{\ocsolnine}\opt{0}{\occonnine}\grenewcommand{\ochilf}{10}}{\ifthenelse{\equal{\octypnine}{1}}{\ocinnine\grenewcommand{\ochilf}{10}}{}}}
                                    {\ifthenelse{\equal{\ochilf}{10}}{\ifthenelse{\equal{\octypten}{0}}{\textbf{\ocnumten}\opt{1,2}{\ocsolten}\opt{0}{\occonten}\grenewcommand{\ochilf}{11}}{\ifthenelse{\equal{\octypten}{1}}{\ocinten\grenewcommand{\ochilf}{11}}{}}}
                                        {\ifthenelse{\equal{\ochilf}{11}}{\ifthenelse{\equal{\octypeleven}{0}}{\textbf{\ocnumeleven}\opt{1,2}{\ocsoleleven}\opt{0}{\occoneleven}\grenewcommand{\ochilf}{12}}{\ifthenelse{\equal{\octypeleven}{1}}{\ocineleven\grenewcommand{\ochilf}{12}}{}}}
                                            {\ifthenelse{\equal{\ochilf}{12}}{\ifthenelse{\equal{\octyptwelve}{0}}{\textbf{\ocnumtwelve}\opt{1,2}{\ocsoltwelve}\opt{0}{\occontwelve}\grenewcommand{\ochilf}{13}}{\ifthenelse{\equal{\octyptwelve}{1}}{\ocintwelve\grenewcommand{\ochilf}{13}}{}}}
                                                {\ifthenelse{\equal{\ochilf}{13}}{\ifthenelse{\equal{\octypthirteen}{0}}{\textbf{\ocnumthirteen}\opt{1,2}{\ocsolthirteen}\opt{0}{\occonthirteen}\grenewcommand{\ochilf}{14}}{\ifthenelse{\equal{\octypthirteen}{1}}{\ocinthirteen\grenewcommand{\ochilf}{14}}{}}}
                                                    {\ifthenelse{\equal{\ochilf}{14}}{\ifthenelse{\equal{\octypfourteen}{0}}{\textbf{\ocnumfourteen}\opt{1,2}{\ocsolfourteen}\opt{0}{\occonfourteen}\grenewcommand{\ochilf}{15}}{\ifthenelse{\equal{\octypfourteen}{1}}{\ocinfourteen\grenewcommand{\ochilf}{15}}{}}}
                                                        {\ifthenelse{\equal{\ochilf}{15}}{\ifthenelse{\equal{\octypfifteen}{0}}{\textbf{\ocnumfifteen}\opt{1,2}{\ocsolfifteen}\opt{0}{\occonfifteen}\grenewcommand{\ochilf}{16}}{\ifthenelse{\equal{\octypfifteen}{1}}{\ocinfifteen\grenewcommand{\ochilf}{16}}{}}}
                                                            {\ifthenelse{\equal{\ochilf}{16}}{\ifthenelse{\equal{\octypsixteen}{0}}{\textbf{\ocnumsixteen}\opt{1,2}{\ocsolsixteen}\opt{0}{\occonsixteen}\grenewcommand{\ochilf}{17}}{\ifthenelse{\equal{\octypsixteen}{1}}{\ocinsixteen\grenewcommand{\ochilf}{17}}{}}}
                                                                {\ifthenelse{\equal{\ochilf}{17}}{\ifthenelse{\equal{\octypseventeen}{0}}{\textbf{\ocnumseventeen}\opt{1,2}{\ocsolseventeen}\opt{0}{\occonseventeen}\grenewcommand{\ochilf}{18}}{\ifthenelse{\equal{\octypseventeen}{1}}{\ocinseventeen\grenewcommand{\ochilf}{18}}{}}}
                                                                    {\ifthenelse{\equal{\ochilf}{18}}{\ifthenelse{\equal{\octypeighteen}{0}}{\textbf{\ocnumeighteen}\opt{1,2}{\ocsoleighteen}\opt{0}{\occoneighteen}\grenewcommand{\ochilf}{19}}{\ifthenelse{\equal{\octypeighteen}{1}}{\ocineighteen\grenewcommand{\ochilf}{19}}{}}}
                                                                        {\ifthenelse{\equal{\ochilf}{19}}{\ifthenelse{\equal{\octypnineteen}{0}}{\textbf{\ocnumnineteen}\opt{1,2}{\ocsolnineteen}\opt{0}{\occonnineteen}\grenewcommand{\ochilf}{20}}{\ifthenelse{\equal{\octypnineteen}{1}}{\ocinnineteen\grenewcommand{\ochilf}{20}}{}}}
                                                                            {\ifthenelse{\equal{\ochilf}{20}}{\ifthenelse{\equal{\octyptwenty}{0}}{\textbf{\ocnumtwenty}\opt{1,2}{\ocsoltwenty}\opt{0}{\occontwenty}\grenewcommand{\ochilf}{21}}{\ifthenelse{\equal{\octyptwenty}{1}}{\ocintwenty\grenewcommand{\ochilf}{21}}{}}}
                                                                                {}}}}}}}}}}}}}}}}}}}}
}

%OC-Kasten: Rechteck mit Textbreite, dann Erkennung fester Spaltenverteilung (1. Argument) für vertikale Unterteilungsstriche und passende minipage-Umgebungen in den Teilkaestchen; Zeilenhoehe als 2. Argument; jeder Teilkasten ruft Inhalt aus \ocinhalt ab, bleibt ohne vorherige Inhaltsangabe leer


\newcommand{\ockasten}[2]{
    \draw (0, -\ochsp) rectangle (\linewidth-0.4pt, -\ochsp-#2);

    \ifthenelse{\equal{#1}{1}}{\node[anchor=north west] at (0, -\ochsp) {\begin{minipage}{\linewidth}\ocinhalt\end{minipage}};}

    {\ifthenelse{\equal{#1}{11}}{\draw (0.5\linewidth-0.2pt, -\ochsp) -- (0.5\linewidth-0.2pt, -\ochsp-#2);\node[anchor=north west] at (0, -\ochsp) {\begin{minipage}{0.48\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.5\linewidth-0.2pt, -\ochsp) {\begin{minipage}{0.48\linewidth}\ocinhalt\end{minipage}};}

        {\ifthenelse{\equal{#1}{12}}{\draw (0.333333\linewidth-0.13pt, -\ochsp) -- (0.333333\linewidth-0.13pt, -\ochsp-#2);\node[anchor=north west] at (0, -\ochsp) {\begin{minipage}{0.32\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.333333\linewidth-0.13pt, -\ochsp) {\begin{minipage}{0.64\linewidth}\ocinhalt\end{minipage}};}

            {\ifthenelse{\equal{#1}{21}}{\draw (0.666667\linewidth-0.26pt, -\ochsp) -- (0.666667\linewidth-0.26pt, -\ochsp-#2);\node[anchor=north west] at (0, -\ochsp) {\begin{minipage}{0.64\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.666667\linewidth-0.26pt, -\ochsp) {\begin{minipage}{0.32\linewidth}\ocinhalt\end{minipage}};}

                {\ifthenelse{\equal{#1}{111}}{\draw (0.333333\linewidth-0.13pt, -\ochsp) -- (0.333333\linewidth-0.13pt, -\ochsp-#2);\draw (0.666667\linewidth-0.26pt, -\ochsp) -- (0.666667\linewidth-0.26pt, -\ochsp-#2);\node[anchor=north west] at (0, -\ochsp) {\begin{minipage}{0.32\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.333333\linewidth-0.13pt, -\ochsp) {\begin{minipage}{0.32\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.666667\linewidth-0.26pt, -\ochsp) {\begin{minipage}{0.32\linewidth}\ocinhalt\end{minipage}};}

                    {\ifthenelse{\equal{#1}{211}}{\draw (0.5\linewidth-0.2pt, -\ochsp) -- (0.5\linewidth-0.2pt, -\ochsp-#2);\draw (0.75\linewidth-0.3pt, -\ochsp) -- (0.75\linewidth-0.3pt, -\ochsp-#2);\node[anchor=north west] at (0, -\ochsp) {\begin{minipage}{0.48\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.5\linewidth-0.2pt, -\ochsp) {\begin{minipage}{0.24\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.75\linewidth-0.3pt, -\ochsp) {\begin{minipage}{0.24\linewidth}\ocinhalt\end{minipage}};}

                        {\ifthenelse{\equal{#1}{121}}{\draw (0.25\linewidth-0.1pt, -\ochsp) -- (0.25\linewidth-0.1pt, -\ochsp-#2);\draw (0.75\linewidth-0.3pt, -\ochsp) -- (0.75\linewidth-0.3pt, -\ochsp-#2);\node[anchor=north west] at (0, -\ochsp) {\begin{minipage}{0.24\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.25\linewidth-0.1pt, -\ochsp) {\begin{minipage}{0.48\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.75\linewidth-0.3pt, -\ochsp) {\begin{minipage}{0.24\linewidth}\ocinhalt\end{minipage}};}

                            {\ifthenelse{\equal{#1}{112}}{\draw (0.25\linewidth-0.1pt, -\ochsp) -- (0.25\linewidth-0.1pt, -\ochsp-#2);\draw (0.5\linewidth-0.2pt, -\ochsp) -- (0.5\linewidth-0.2pt, -\ochsp-#2);\node[anchor=north west] at (0, -\ochsp) {\begin{minipage}{0.24\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.25\linewidth-0.1pt, -\ochsp) {\begin{minipage}{0.24\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.5\linewidth-0.2pt, -\ochsp) {\begin{minipage}{0.48\linewidth}\ocinhalt\end{minipage}};}

                                {\ifthenelse{\equal{#1}{1111}}{\draw (0.25\linewidth-0.1pt, -\ochsp) -- (0.25\linewidth-0.1pt, -\ochsp-#2);\draw (0.5\linewidth-0.2pt, -\ochsp) -- (0.5\linewidth-0.2pt, -\ochsp-#2);\draw (0.75\linewidth-0.3pt, -\ochsp) -- (0.75\linewidth-0.3pt, -\ochsp-#2);\node[anchor=north west] at (0, -\ochsp) {\begin{minipage}{0.24\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.25\linewidth-0.1pt, -\ochsp) {\begin{minipage}{0.24\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.5\linewidth-0.2pt, -\ochsp) {\begin{minipage}{0.24\linewidth}\ocinhalt\end{minipage}};\node[anchor=north west] at (0.75\linewidth-0.3pt, -\ochsp) {\begin{minipage}{0.24\linewidth}\ocinhalt\end{minipage}};}
                                    {}}}}}}}}}
    \FPeval{\ochsp}{\ochsp+#2}
}

% experimental
\ExplSyntaxOn

\msg_new:nnn { kastenarray } { lengthmismatch }
{ !~Length~mismatch:~The~number~of~labels~(#1)~and~contents~(#2)~do~not~match. }

% package level definitions
\tl_new:N \l__kastenarray_left_tl
\tl_new:N \l__kastenarray_right_tl
\int_new:N \l_len_int
\tl_new:N \l_row_tl
\tl_new:N \l_tmpl_tl
\tl_new:N \l_tmpr_tl
\tl_new:N \l_frame_tl
\dim_new:N \l_box_width_dim  % Declare \l_box_width_dim as a dimension variable

% public package interface command
\cs_new:Npn \kastenarray_zip:nnnnnn #1 #2 #3 #4 #5 #6 {
  \clist_set:Nx \l__kastenarray_left_tl {#4}
  \clist_set:Nn \l__kastenarray_right_tl {#5}
  \tl_clear:N \l_row_tl
  \tl_clear:N \l_tmpl_tl
  \tl_clear:N \l_tmpr_tl
  \tl_clear:N \l_frame_tl
  \int_set:Nn \l_len_int { \clist_count:N \l__kastenarray_left_tl }
  \int_step_inline:nnnn 1 1 {\l_len_int - 1}
    {%
      \clist_pop:NN \l__kastenarray_left_tl \l_tmpl_tl
      \clist_pop:NN \l__kastenarray_right_tl \l_tmpr_tl
      \tl_set:NV \l_frame_tl {\begin{minipage}[t][#2][t]{#1}}
        \tl_put_right:NV \l_frame_tl {\textbf{\l_tmpl_tl}\par\centering}
        \tl_if_eq:nnTF {#6} {T} { \tl_put_right:NV \l_frame_tl {\l_tmpr_tl} } { \tl_put_right:Nn \l_frame_tl {\opt{1,2}{\l_tmpr_tl}} }
        \tl_put_right:NV \l_frame_tl {\end{minipage}}
      \tl_put_right:NV \l_row_tl {\begin{tcolorbox}}
        \tl_put_right:Nx \l_row_tl {\exp_not:V \l_frame_tl}
        \tl_put_right:NV \l_row_tl {\end{tcolorbox}}
      %\tl_put_right:Nx \l_row_tl { \frame{ \exp_not:V \l_frame_tl} }
      \tl_put_right:NV \l_row_tl {\hspace*{#3}}
      \tl_put_right:Nn \l_row_tl {&}
    }
  \clist_pop:NN \l__kastenarray_left_tl \l_tmpl_tl
  \clist_pop:NN \l__kastenarray_right_tl \l_tmpr_tl
  \tl_set:NV \l_frame_tl {\begin{minipage}[t][#2][t]{#1}}
    \tl_put_right:NV \l_frame_tl {\textbf{\l_tmpl_tl}\par\centering}
    \tl_if_eq:nnTF {#6} {T} { \tl_put_right:NV \l_frame_tl {\l_tmpr_tl} } { \tl_put_right:Nn \l_frame_tl {\opt{1,2}{\l_tmpr_tl}} }
    \tl_put_right:NV \l_frame_tl {\end{minipage}}
  \tl_put_right:NV \l_row_tl {\begin{tcolorbox}}
    \tl_put_right:Nx \l_row_tl {\exp_not:V \l_frame_tl}
    \tl_put_right:NV \l_row_tl {\end{tcolorbox}}
  %\tl_put_right:Nx \l_row_tl { \frame{ \exp_not:V \l_frame_tl} }
  %\tl_put_right:Nn \l_row_tl {\\}
  \begin{center}
    \tcbset{
      width=#1 + 6.3pt,
      colframe=black,
      colback=white,
      boxrule=0.4pt,
      arc=0pt,
      halign=left,
      boxsep=3pt,
      left=0pt,
      right=0pt,
      top=0pt,
      bottom=0pt,
    }
    \setlength{\tabcolsep}{0pt}
    \setlength{\textfloatsep}{0pt}
    \setlength{\parskip}{0pt}
    \begin{tabular}{*{\l_len_int}{c}}
      \l_row_tl
    \end{tabular}
  \end{center}
}

% xparse interface
\NewDocumentCommand{\kastenarraybase}{ O{} m O{0cm} O{t} m m O{} }{
% Split labels and contents into sequences
\seq_set_split:Nnx \l_tmpa_seq {,} {#5}
\seq_set_split:Nnn \l_tmpb_seq {,} {#6}
% Check if the number of labels and contents match
\int_set:Nn \l_tmpa_int {\seq_count:N \l_tmpa_seq}
\int_set:Nn \l_tmpb_int {\seq_count:N \l_tmpb_seq}
\int_compare:nNnF {\l_tmpa_int} = {\l_tmpb_int} {
% Number of labels and contents do not match
% The variable expansion somehow does not work yet...
%\msg_fatal:nnxx {kastenarray} {lengthmismatch} {\int_use:N \l_tmpa_int #5} {\int_use:N \l_tmpb_int}
\msg_fatal:nnxx {kastenarray} {lengthmismatch} {\int_use:N \l_tmpa_int} {\int_use:N \l_tmpb_int}
}

% Determine the box width based on the first argument
\tl_if_empty:nTF {#1} {
  % Calculate width dynamically if not provided
  \fp_set:Nn \l_box_width_fp {(\dim_to_fp:n {\linewidth} - (\l_tmpa_int - 1) * \dim_to_fp:n {#3}) / \l_tmpb_int - \dim_to_fp:n {6.3pt}}
  \dim_set:Nn \l_box_width_dim {\fp_to_dim:N \l_box_width_fp}
} {
  % Use the provided width if given, converting it to a floating-point number
  \dim_set:Nn \l_box_width_dim {#1}
}

\tl_if_empty:nTF {#7} {
  % If the 7th argument is empty, only show the content of the boxes with opt{1,2}
  \kastenarray_zip:nnnnnn {\l_box_width_dim} {#2} {#3} {#5} {#6} {F}
} {
  % Otherwise, always show the content of the boxes
  \kastenarray_zip:nnnnnn {\l_box_width_dim} {#2} {#3} {#5} {#6} {T}
}

% Conditionally add vspace if the fourth argument is "t"
\IfValueTF{#4}{%
  \tl_if_eq:nnTF {#4} {t} {
    \vspace*{-2.16\baselineskip}
  }{}
}{}
}

\NewDocumentCommand{\kastenarray}{ O{} m O{0cm} O{t} m m }{\kastenarraybase[#1]{#2}[#3][#4]{#5}{#6}}

\NewDocumentCommand{\kastenarraycustom}{ O{} m O{0cm} O{t} m }{
  \seq_set_split:Nnn \l_tmpb_seq {,} {#5}
  \int_set:Nn \l_tmpb_int {\seq_count:N \l_tmpb_seq}

  \tl_clear:N \l_tmpa_tl
  \int_step_inline:nnn {2} {\l_tmpb_int} {
    \tl_put_right:Nn \l_tmpa_tl {{~},}
  }
  \tl_put_right:Nn \l_tmpa_tl {{~}}
  \str_clear_new:N \l_comma_string_str
  \str_set:Nx \l_comma_string_str {\tl_use:N \l_tmpa_tl}

  \kastenarraybase[#1]{#2}[#3][#4]{\l_tmpa_tl}{#5}[custom]
}

\ExplSyntaxOff

% other commands
%================================
\newcommand{\marcs}[1]{\mbox{(#1~Pkt.)}}
\newcommand{\marcsinl}[1]{\mbox{\emph{(#1 Pkt.)}}}
\newcommand{\from}[1]{\vspace{-\parskip}\vspace{-5pt}   % -1.8\parskip
  {\normalsize\itshape\color{gray} (#1)}\par}
\newcommand{\auth}[1]{{\normalsize\itshape(Idee: #1)}\par\vspace*{4pt}}
\newcommand{\diffic}[1]{% Difficulty estimation (1-7)
    \ifthenelse{\equal{#1}{1}}{\LEFTcircle\Circle\Circle}          % 1-2 Pkt.
    {\ifthenelse{\equal{#1}{2}}{\CIRCLE\Circle\Circle}            % 2-3 Pkt.
        {\ifthenelse{\equal{#1}{3}}{\CIRCLE\LEFTcircle\Circle}      % 3-4 Pkt.
            {\ifthenelse{\equal{#1}{4}}{\CIRCLE\CIRCLE\Circle}        % 4-5 Pkt.
                {\ifthenelse{\equal{#1}{5}}{\CIRCLE\CIRCLE\LEFTcircle}  % 5-6 Pkt.
                    {\ifthenelse{\equal{#1}{6}}{\CIRCLE\CIRCLE\CIRCLE}    % 6-7 Pkt.
                        {\ifthenelse{\equal{#1}{7}}{\CIRCLE\CIRCLE\CIRCLE*} % > 7 Pkt.
                            {}}}}}}}}                                           % other

\newcommand{\picright}[3]{
  \begin{minipage}[t]
    {\textwidth-1em-#1}#2
  \end{minipage}\hfill % to put pictures aside text
  \begin{minipage}[t]
    {#1}#3
  \end{minipage}}

\newcommand{\picleft}[3]{\begin{minipage}[t]{#1}#3\end{minipage}
  \hfill\begin{minipage}[t]{\textwidth-1em-#1}#2\end{minipage}}

\newcommand{\listpicright}[3]{\begin{minipage}[t]
    {\textwidth-\leftmargin-1em-#1}#2\end{minipage}\hfill
  % to put pictures aside text in list
  \begin{minipage}[t]{#1}#3\end{minipage}}

\newcommand{\leadingzero}[1]{\ifnum #1<10 0\number#1\else\number#1\fi}
\newcommand{\todayshort}{\leadingzero{\day}.\leadingzero{\month}.\the\year}
\newcommand{\hide}[1]{}

\newcommand{\authorcom}[1]{\todo[color=green!40,author=Autor, inline]{#1}}
\newcommand{\corone}[1]{\todo[color=blue!40,author=Erstkorrektur, inline]{#1}}
\newcommand{\cortwo}[1]{\todo[color=orange!40,author=Zweitkorrektur, inline]{#1}}
\newcommand{\corend}[1]{\todo[color=magenta!40,author=Endkorrektur, inline]{#1}}

\newcommand{\changefont}[3]{
  \fontfamily{#1} \fontseries{#2} \fontshape{#3} \selectfont}

\newcommand{\millipapier}[3]{
  \begin{center}
    \begin{tikzpicture}[scale=#1]
      % Draw the grid (millimeter paper)
      \draw[step=1mm, lightgray, very thin] (0, 0) grid (#2, #3); % 1mm steps
      \draw[step=5mm, gray, very thin] (0, 0) grid (#2, #3);    % 5mm steps (darker & thin)
      \draw[step=10mm, gray, thin] (0, 0) grid (#2, #3);    % 10mm steps (darker & thick)
    \end{tikzpicture}
  \end{center}}

% Lückentextkasten
\makeatletter
\newlength{\icho@gaptextwidth}

\newcommand{\gaptext}[2]{%
  \begingroup
    \ifstrempty{#2}{%
      \settowidth{\icho@gaptextwidth}{#1}%
      \addtolength{\icho@gaptextwidth}{2em}%
    }{%
      \setlength{\icho@gaptextwidth}{#2}%
    }%
    \opt{1,2}{%
      \underline{%
        \makebox[\icho@gaptextwidth][c]{%
          \textcolor{red}{#1}%
        }%
      }%
    }%
    \opt{0}{%
      \underline{\hspace{\icho@gaptextwidth}}%
    }%
  \endgroup
}
\makeatother

%Befehle um Kastenausgabe in Schuelerversion zu unterlassen
\newcommand{\kastenok}[3]{\opt{1,2}{\festkasten{#1}{#2}{#3}}\opt{0}{\ifthenelse{\equal{\kastenanzeigen}{0}}{}{\ifthenelse{\equal{\kastenanzeigen}{1}}{\festkasten{#1}{#2}{#3}}{}}}}
\newcommand{\selfkastenok}[2]{\opt{1,2}{\selfkasten{#1}{#2}}\opt{0}{\ifthenelse{\equal{\kastenanzeigen}{0}}{}{\ifthenelse{\equal{\kastenanzeigen}{1}}{\selfkasten{#1}{#2}}{}}}}
\newcommand{\umbruchkastenok}[6]{\opt{1,2}{\umbruchkasten{#1}{#2}{#3}{#4}{#5}{#6}}\opt{0}{\ifthenelse{\equal{\kastenanzeigen}{0}}{}{\ifthenelse{\equal{\kastenanzeigen}{1}}{\umbruchkasten{#1}{#2}{#3}{#4}{#5}{#6}}{}}}}
\newcommand{\ockastenok}[2]{\opt{1,2}{\ockasten{#1}{#2}}\opt{0}{\ifthenelse{\equal{\kastenanzeigen}{0}}{}{\ifthenelse{\equal{\kastenanzeigen}{1}}{\ockasten{#1}{#2}}{}}}}
\NewDocumentCommand{\kastenarrayok}{ O{} m O{0cm} O{t} m m }{\opt{0}{\ifthenelse{\equal{\kastenanzeigen}{0}}{}{\ifthenelse{\equal{\kastenanzeigen}{1}}{\kastenarray[#1]{#2}[#3][#4]{#5}{#6}}\opt{1,2}{\kastenarray[#1]{#2}[#3][#4]{#5}{#6}}{}}}}
\NewDocumentCommand{\kastenarraycustomok}{ O{} m O{0cm} O{t} m }{\opt{0}{\ifthenelse{\equal{\kastenanzeigen}{0}}{}{\ifthenelse{\equal{\kastenanzeigen}{1}}{\kastenarraycustom[#1]{#2}[#3][#4]{#5}}\opt{1,2}{\kastenarraycustom[#1]{#2}[#3][#4]{#5}}{}}}}


%% ***************************
%% **** ENDE Klassendatei ****
%% ***************************

