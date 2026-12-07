# TechReport — 科技报告 LaTeX 模板（表 E.1）

依据《科技报告中的字号和字体》（表 E.1）制作的 LaTeX 模板，封面、前置部分、主体、后置部分的全部字号/字体均按表 E.1 实现，可直接在 Overleaf 上用，也可在本地用 XeLaTeX 编译。

快速开始：把本仓库下载为 zip，在 Overleaf 点 **New Project → Upload Project** 上传即可；或克隆后本地运行 `xelatex main.tex`（参考文献需 `xelatex → bibtex → xelatex → xelatex`）。

依据来源（表 E.1 原表照片，见 `docs/table-e1.jpg`）：

![表 E.1：科技报告中的字号和字体](docs/table-e1.jpg)

## 文件

| 文件 | 说明 |
|---|---|
| `techreport.cls` | 模板类文件，全部字号/字体规则都在这里 |
| `main.tex` | 示例文档，覆盖封面、摘要、目录、图表、参考文献、附录全流程 |
| `main.pdf` | 示例编译结果（本地 XeLaTeX 编译，供对照） |

## 在 Overleaf 上使用

1. 下载 `techreport-template.zip`，在 Overleaf 点 **New Project → Upload Project**，上传该 zip；
2. 左上角 Menu → **Compiler 选 XeLaTeX**（必须，PDFLaTeX 编译不了中文）；
3. 点 **Recompile**。第一次编译后目录为空是正常的，再点一次 Recompile 即可。

也可以新建空白项目后单独上传 `techreport.cls` + 自己的 `.tex`，正文第一行写：

```latex
\documentclass{techreport}
```

## 本地编译

```bash
xelatex main.tex
xelatex main.tex   # 第二遍生成目录、图表编号
xelatex main.tex   # 第三遍定稿
```

## 表 E.1 的落实情况

| 位置 | 字体和字号 | 模板中的实现 |
|---|---|---|
| 封面题名 | 二号黑体 | `\maketitle` 中 `\heiti\zihao{2}` |
| 卷、册、篇编号和副题名 | 小二宋体 | `\volumeno` / `\subtitle`，`\songti\zihao{-2}` |
| 英文题名 | Times New Roman 小二 | `\englishtitle`，`\rmfamily\zihao{-2}` |
| 英文卷、册、篇编号和副题名 | Times New Roman 三号 | `\englishsubtitle`，`\rmfamily\zihao{3}` |
| 封面其他内容（作者/单位/日期等） | 四号宋体 | `\songti\zihao{4}` |
| 摘要页、序或引言、致谢、目录、插图和附表清单、符号和缩略语说明的标题 | 三号黑体 | `\frontheading` / `abstract` / `preface` / `acknowledgement` / `symbols` 等环境 |
| 上述各页内容 | 五号宋体 | 正文默认 `\songti\zihao{5}` |
| 章、节编号和标题 | 五号黑体 | `\ctexset` 中 chapter / section / subsection |
| 正文内容 | 五号宋体 | 全文默认 |
| 图、表编号和标题 | 五号黑体 | `caption` 设置 |
| 表文、注释 | 小五宋体 | `tabular` 环境自动小五宋体；脚注 `\footnotesize` 重定义；表注用 `\tablenote{...}` |
| 参考文献标题 | 五号黑体 | `thebibliography` 的章标题沿用五号黑体 |
| 参考文献内容 | 五号宋体 | `thebibliography` 环境内五号宋体 |
| 附录编号、标题 | 五号黑体 | `\appendix` 后 `\chapter` 沿用五号黑体 |
| 附录内容 | 五号宋体 | 正文默认 |
| 索引 / 索引内容 | 五号黑体 / 五号宋体 | `\printindex` |

## 常用命令

```latex
\title{中文题名}              % 二号黑体
\subtitle{副题名}             % 小二宋体
\volumeno{第 1 卷}            % 小二宋体
\englishtitle{English Title} % Times New Roman 小二
\englishsubtitle{Volume 1}   % Times New Roman 三号
\reportno{报告编号：...}      % 四号宋体
\author{作者} \institution{单位} \funding{资助项目} \date{2026 年 12 月}
\maketitle                    % 生成封面（\makecover 同义）

\begin{abstract} ... \keywords{关键词1；关键词2} \end{abstract}
\begin{englishabstract} ... \englishkeywords{...} \end{englishabstract}
\begin{preface} ... \end{preface}              % 序
\begin{acknowledgement} ... \end{acknowledgement}  % 致谢
\begin{symbols} \item[$x_t$] 观测值 \end{symbols}  % 符号和缩略语说明
\tableofcontents \listoffigures \listoftables
\tablenote{...}   % 表注，小五宋体
```

## 参考文献（GB/T 7714-2015）

模板已接入 `gbt7714`（顺序编码制，`techreport.cls` 内加载），用法：

```latex
% 正文中引用
长短期记忆网络是常用的时序模型\cite{hochreiter1997}。
多篇引用会自动压缩：\cite{cao2024,xu2025,zhang2025}  % → [4-6]

% 文末（\bibliography 前的样式行只需写一次）
\bibliographystyle{gbt7714-numerical}
\bibliography{refs}
```

- 文献库是 `refs.bib`（已含 4 条公开经典文献示例：英文期刊、英文会议、中英文专著，可直接替换为自己的文献）。
- 编译顺序：`xelatex → bibtex → xelatex → xelatex`。Overleaf 上不用管，点 Recompile 时它会自动跑 bibtex。
- 著者-出版年制：把 `\bibliographystyle{gbt7714-numerical}` 换成 `\bibliographystyle{gbt7714-author-year}` 即可，正文仍用 `\cite`。
- 参考文献标题五号黑体、内容五号宋体（与表 E.1 一致），已实测。
- 不想用 `.bib` 时，手动写 `thebibliography` 环境仍然可用（回归测试通过，`\cite` 正常编号）。

## 可调整的地方

- **页边距**：`techreport.cls` 中 `\geometry{...}` 一行，目前 A4、上下左右各 25mm。
- **行距**：正文 1.5 倍行距（`\linespread{1.5}`），在 cls 的 `\AtBeginDocument` 中改。
- **章号形式**：默认“第一章”，如需阿拉伯数字（1、2…），取消 cls 中 `\ctexset` 里 `chapter/name = {,},` 一行的注释。
- **中文字体**：Overleaf 上自动用 Fandol（宋体/黑体）。本地 Windows 编译想用仿宋/黑体系统字体，可改成 `\documentclass[fontset=windows]{techreport}`。
- **西文字体**：优先 Times New Roman，Overleaf 上有；本机若无，自动回退到 Liberation Serif / TeX Gyre Termes（度量兼容），再没有则保持默认，不报错。

## 注意

- 表 E.1 规定**章、节标题只有五号黑体**，比常规模板的章标题小很多，模板是严格按表做的；如果单位实际要求章标题更大（如三号），改 cls 中 `\ctexset` 的 `chapter/format` 为 `\heiti\zihao{3}` 即可。
- 图、表标题是黑体五号，示例中“图 2.1”“表 2.1”即为该样式。
- 索引需先在正文中使用 `\index{...}` 标注，再运行 `makeindex` 后重新编译才会出现内容；示例中的 `\printindex` 在无索引项时为空页。
