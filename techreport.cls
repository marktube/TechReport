% techreport.cls — 科技报告 LaTeX 模板
% 依据：科技报告中的字号和字体（表 E.1）
%   前置部分：封面题名 二号黑体 / 卷册篇编号和副题名 小二宋体 /
%             英文题名 Times New Roman 小二 / 英文卷册篇编号和副题名 Times New Roman 三号 /
%             其他内容 四号宋体；
%             摘要页/序或引言/致谢/目录/插图和附表清单/符号和缩略语说明 标题 三号黑体，
%             内容 五号宋体
%   主体部分：章、节编号和标题 五号黑体 / 正文 五号宋体 /
%             图、表编号和标题 五号黑体 / 表文、注释 小五宋体；
%             参考文献 标题 五号黑体 / 内容 五号宋体
%   后置部分：附录编号、标题 五号黑体 / 附录内容 五号宋体；
%             索引 五号黑体 / 索引内容 五号宋体
% 编译方式：XeLaTeX（Overleaf：Menu → Compiler → XeLaTeX）
%   Overleaf 上中文字体自动用 Fandol（\songti=宋体，\heiti=黑体），
%   本地 Windows 可在 \documentclass 后加 fontset=windows 选项。
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{techreport}[2026/12/07 v1.0 科技报告模板（表 E.1）]

% ---- 类选项透传给 ctexbook（如 fontset=windows, twoside 等）----
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

% 正文基准字号：五号（10.5pt），与表 E.1 正文一致
\LoadClass[UTF8, zihao=5, a4paper, oneside, openany]{ctexbook}

% ================= 宏包 =================
\RequirePackage{geometry}
\RequirePackage{graphicx}
\RequirePackage{booktabs, array, longtable}
\RequirePackage{caption}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage{etoolbox}
\RequirePackage{makeidx}
\RequirePackage{xcolor}

% 版面：A4，上下左右各 25mm（常见科技报告版式；按单位要求可改）
\geometry{a4paper, top=25mm, bottom=25mm, left=25mm, right=25mm,
  headheight=15pt, headsep=8mm, footskip=10mm}

% ================= 字体 =================
% 西文主字体：Times New Roman（Overleaf 上若无此字体，自动回退到
%  metric 兼容的 TeX Gyre Termes，版式不变）
\@ifpackageloaded{fontspec}{%
  % 三级回退：Times New Roman → Liberation Serif（度量兼容）→
  % TeX Gyre Termes（度量兼容）；都没有则保持默认西文字体，不报错
  \IfFontExistsTF{Times New Roman}
    {\setmainfont{Times New Roman}}
    {\IfFontExistsTF{Liberation Serif}
      {\setmainfont{Liberation Serif}}
      {\IfFontExistsTF{TeX Gyre Termes}
        {\setmainfont{TeX Gyre Termes}}
        {}}}%
}{}
% 中文字体由 ctex 接管：\songti=宋体，\heiti=黑体，\kaishu=楷体，\fangsong=仿宋
% 正文：五号宋体，1.5 倍行距
\AtBeginDocument{%
  \songti\zihao{5}%
  \linespread{1.5}\selectfont
}

% ================= 页眉页脚 =================
\pagestyle{fancy}
\fancyhf{}
\fancyfoot[C]{\songti\zihao{5}\thepage}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}
% 章节首页也用同样的页脚（去掉默认 plain 的页眉横线）
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[C]{\songti\zihao{5}\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
}

% ================= 章节标题：五号黑体（表 E.1 主体部分） =================
\ctexset{
  chapter = {
    format     = \heiti\zihao{5},
    beforeskip = 18pt,
    afterskip  = 12pt,
    pagestyle  = plain,
  },
  section = {
    format     = \heiti\zihao{5},
    beforeskip = 14pt,
    afterskip  = 8pt,
  },
  subsection = {
    format     = \heiti\zihao{5},
    beforeskip = 12pt,
    afterskip  = 6pt,
  },
  subsubsection = {
    format     = \heiti\zihao{5},
    beforeskip = 10pt,
    afterskip  = 6pt,
  },
  % 章名默认“第 X 章”；如需阿拉伯数字章号（1、2…），取消下行注释
  % chapter/name = {,},
}

% ================= 前置部分标题：三号黑体（表 E.1 前置部分） =================
% 前置部分的摘要、序、致谢、目录等不用 \chapter*（那会是五号），
% 而用这个统一的大标题：三号黑体、居中。
\newcommand{\frontheading}[1]{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}%
  {\centering\heiti\zihao{3} #1\par}%
  \vspace{12pt}%
}
% 同前置标题，但不写入目录（目录、插图清单、附表清单本身不用列入目录）
\newcommand{\frontheadingnotoc}[1]{%
  \clearpage
  \phantomsection
  {\centering\heiti\zihao{3} #1\par}%
  \vspace{12pt}%
}

% 目录、插图清单、附表清单的内容：五号宋体
% （重定义 \l@chapter / \l@section，去掉目录中章条目的加粗）
\renewcommand{\l@chapter}[2]{%
  \@dottedtocline{0}{0em}{1.5em}{\songti\zihao{5}#1}{\songti\zihao{5}#2}}
\renewcommand{\l@section}[2]{%
  \@dottedtocline{1}{1.5em}{2.3em}{\songti\zihao{5}#1}{\songti\zihao{5}#2}}
\renewcommand{\l@subsection}[2]{%
  \@dottedtocline{2}{3.8em}{3.2em}{\songti\zihao{5}#1}{\songti\zihao{5}#2}}
\renewcommand{\l@figure}[2]{%
  \@dottedtocline{1}{1.5em}{2.3em}{\songti\zihao{5}#1}{\songti\zihao{5}#2}}
\renewcommand{\l@table}[2]{%
  \@dottedtocline{1}{1.5em}{2.3em}{\songti\zihao{5}#1}{\songti\zihao{5}#2}}

\renewcommand{\tableofcontents}{%
  \frontheadingnotoc{\contentsname}%
  \songti\zihao{5}%
  \@starttoc{toc}%
  \clearpage
}
\renewcommand{\listoffigures}{%
  \frontheadingnotoc{\listfigurename}%
  \songti\zihao{5}%
  \@starttoc{lof}%
  \clearpage
}
\renewcommand{\listoftables}{%
  \frontheadingnotoc{\listtablename}%
  \songti\zihao{5}%
  \@starttoc{lot}%
  \clearpage
}

% ================= 封面字段 =================
% \title{中文题名}、\author{作者}、\date{日期} 沿用 LaTeX 自带命令。
\def\@subtitle{}
\newcommand{\subtitle}[1]{\gdef\@subtitle{#1}}
\def\@volumeno{}
\newcommand{\volumeno}[1]{\gdef\@volumeno{#1}}        % 卷、册、篇编号
\def\@englishtitle{}
\newcommand{\englishtitle}[1]{\gdef\@englishtitle{#1}}
\def\@englishsubtitle{}
\newcommand{\englishsubtitle}[1]{\gdef\@englishsubtitle{#1}}
\def\@reportno{}
\newcommand{\reportno}[1]{\gdef\@reportno{#1}}        % 报告编号
\def\@institution{}
\newcommand{\institution}[1]{\gdef\@institution{#1}}  % 完成单位
\def\@funding{}
\newcommand{\funding}[1]{\gdef\@funding{#1}}          % 资助项目（封面其他内容）

% 封面：题名 二号黑体；卷册篇编号和副题名 小二宋体；
%       英文题名 Times New Roman 小二；英文副题名 Times New Roman 三号；
%       其他内容 四号宋体
\renewcommand{\maketitle}{%
  \begin{titlepage}%
    \thispagestyle{empty}%
    \centering
    \vspace*{18mm}%
    {\songti\zihao{4} \@reportno \par}%
    \vspace{14mm}%
    % 中文题名：二号黑体
    {\heiti\zihao{2} \@title \par}%
    \vspace{8mm}%
    % 卷、册、篇编号和副题名：小二宋体
    \ifx\@volumeno\@empty\else
      {\songti\zihao{-2} \@volumeno \par}\vspace{4mm}%
    \fi
    \ifx\@subtitle\@empty\else
      {\songti\zihao{-2} \@subtitle \par}\vspace{4mm}%
    \fi
    \vspace{10mm}%
    % 英文题名：Times New Roman 小二
    \ifx\@englishtitle\@empty\else
      {\rmfamily\zihao{-2} \@englishtitle \par}\vspace{4mm}%
    \fi
    % 英文卷、册、篇编号和副题名：Times New Roman 三号
    \ifx\@englishsubtitle\@empty\else
      {\rmfamily\zihao{3} \@englishsubtitle \par}\vspace{4mm}%
    \fi
    \vfill
    % 其他内容：四号宋体（minipage 居中，过长内容自动换行；
    %   注意：这里不能用 tabular，因为 cls 的“表格正文小五宋体”钩子
    %   （\AtBeginEnvironment{tabular}）会把封面这几行也改成小五，
    %   2026-12-07 实测出过这个 bug）
    {\songti\zihao{4}%
      \begin{minipage}{0.85\textwidth}%
        \centering
        \@author\par\vspace{4mm}%
        \@institution\par\vspace{4mm}%
        \@funding\par\vspace{4mm}%
        \@date\par
      \end{minipage}\par}%
    \vspace{20mm}%
  \end{titlepage}%
  \setcounter{page}{1}%
}
% 别名，语义更直白
\newcommand{\makecover}{\maketitle}

% ================= 摘要 =================
\newcommand{\keywords}[1]{%
  \par\vspace{10pt}%
  \noindent{\heiti\zihao{5}关键词：}{\songti\zihao{5}#1}%
}
\newcommand{\englishkeywords}[1]{%
  \par\vspace{10pt}%
  \noindent{\rmfamily\bfseries\zihao{5}Keywords: }{\rmfamily\zihao{5}#1}%
}
% 中文摘要：标题 三号黑体，内容 五号宋体
\newenvironment{abstract}{%
  \frontheading{摘要}%
  \songti\zihao{5}%
}{%
  \clearpage
}
% 英文摘要：标题 Times New Roman 三号加粗，内容 Times New Roman 五号
\newenvironment{englishabstract}{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{chapter}{Abstract}%
  {\centering\rmfamily\bfseries\zihao{3} Abstract\par}%
  \vspace{12pt}%
  \rmfamily\zihao{5}%
}{%
  \clearpage
}

% ================= 序 / 致谢 / 符号说明 =================
% 标题 三号黑体，内容 五号宋体
\newenvironment{preface}{%
  \frontheading{序}%
  \songti\zihao{5}%
}{%
  \clearpage
}
\newenvironment{acknowledgement}{%
  \frontheading{致谢}%
  \songti\zihao{5}%
}{%
  \clearpage
}
\newenvironment{symbols}{%
  \frontheading{符号和缩略语说明}%
  \songti\zihao{5}%
  \begin{description}[labelwidth=3.5em, leftmargin=4em, itemsep=2pt, font=\songti\zihao{5}]%
}{%
  \end{description}%
  \clearpage
}

% ================= 图、表 =================
% 图、表编号和标题：五号黑体；表文：小五宋体；注释：小五宋体
% 注：caption 的 font 选项不能直接放 \zihao（不可展开），
%     须先用 \DeclareCaptionFont 声明再引用。
\DeclareCaptionFont{techcaption}{\heiti\zihao{5}}
\captionsetup{
  font=techcaption, labelfont=techcaption,
  labelsep=quad, skip=6pt,
}
% 表格正文：小五宋体
\AtBeginEnvironment{tabular}{\zihao{-5}\songti}
\AtBeginEnvironment{longtable}{\zihao{-5}\songti}
% 表格内的行距略收紧，避免小五字配 1.5 倍行距过松
\AtBeginEnvironment{tabular}{\linespread{1.2}\selectfont}
\AtBeginEnvironment{longtable}{\linespread{1.2}\selectfont}
% 表注（\tablenote 式手写注释）：小五宋体
\newcommand{\tablenote}[1]{%
  \par{\songti\zihao{-5} 注：#1}%
}
% 脚注（注释）：小五宋体
\renewcommand{\footnotesize}{\zihao{-5}\songti}
\setlength{\footnotesep}{8pt}

% ================= 参考文献（GB/T 7714-2015） =================
% 顺序编码制：正文中用 \cite{key} 引用，文末写
%   \bibliographystyle{gbt7714-numerical}
%   \bibliography{refs}
% 即可按 GB/T 7714-2015 编排（[1]、[2]…，多篇引用自动压缩为 [1-3]）。
% 著者-出版年制：把样式换成 gbt7714-author-year（正文引用仍用 \cite）。
% 标题（\bibname）沿用 \chapter*，即五号黑体；内容：五号宋体。
% 手动写 thebibliography 环境仍然可用（见 README）。
\RequirePackage{gbt7714}
\AtBeginEnvironment{thebibliography}{\songti\zihao{5}\linespread{1.3}\selectfont}

% ================= 附录 / 索引 =================
% 附录、索引的章标题沿用 \chapter* / \chapter，即五号黑体；内容五号宋体
\AtBeginDocument{%
  \renewcommand{\appendixname}{附录}%
}
\makeindex

% 超链接（最后加载，避免与 ctex 冲突）
\RequirePackage[hidelinks, bookmarksnumbered]{hyperref}
\AtBeginDocument{\hypersetup{pdftitle={\@title}, pdfauthor={\@author}}}

\endinput
