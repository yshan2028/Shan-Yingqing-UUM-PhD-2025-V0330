\NeedsTeXFormat{LaTeX2e}
%% 定义文档类信息
\ProvidesClass{uumthesis}[2016/12/07 version 1.7]

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 1. 包和选项的预加载和设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 抑制特定警告信息，避免重复定义的警告
\RequirePackage{silence}
\WarningFilter{float}{Can't redefine}

%% 定义用于控制 URL 字体的布尔变量
\newif\if@urltt   %% 等宽字体（如 Courier）
\newif\if@urlsf   %% 无衬线字体（如 Helvetica）
\newif\if@urlrm   %% 衬线字体（如 Times）

%% 定义用于控制图形边框的布尔变量
\newif\if@boxfig  %% 是否为图形添加边框

%% 定义是否在目录中显示附录的布尔变量
\newif\if@appendixintoc   %% 是否在目录中显示附录部分
\@appendixintoctrue       %% 默认显示附录在目录中

%% 定义用于选择论文字体（Times 或 Arial）的布尔变量
\newif\if@timesthesis
%% 定义选项来设置字体
\DeclareOption{times}{\@timesthesistrue}     %% 使用 Times 字体
\DeclareOption{arial}{\@timesthesisfalse}    %% 使用 Arial 字体

%% 定义其他选项的布尔变量，用于处理目录等格式
\newif\if@singlespacetitle    %% 封面标题是否单倍行距
\newif\if@tocCAPSref          %% 目录中"参考文献"标题是否大写
\newif\if@tocCAPSfront        %% 目录中前置部分标题是否大写
\newif\if@tocCAPSapp          %% 目录中"附录"标题是否大写
\newif\if@chapnumwords        %% 章节编号是否使用文字表示
\newif\if@tocchapnumwords     %% 目录中章节编号是否使用文字表示
\newif\if@tocpage             %% 是否在目录顶部添加"Page"标签
\newif\if@lotpage             %% 是否在表格目录顶部添加"TABLE，TITLE， Page"标签
\newif\if@lofpage             %% 是否在插图目录顶部添加"FIGURE, TITLE， Page"标签
\newif\if@loppage             %% 是否在图版目录顶部添加"Page"标签

%% 定义上述选项及其对应的布尔变量
\DeclareOption{singlespacetitle}{\@singlespacetitletrue}
\DeclareOption{tocCAPSref}{\@tocCAPSreftrue}
\DeclareOption{tocCAPSfront}{\@tocCAPSfronttrue}
\DeclareOption{tocCAPSapp}{\@tocCAPSapptrue}
\DeclareOption{chapnumwords}{\@chapnumwordstrue}
\DeclareOption{tocchapnumwords}{\@tocchapnumwordstrue}
\DeclareOption{tocpage}{\@tocpagetrue}
\DeclareOption{lotpage}{\@lotpagetrue}
\DeclareOption{lofpage}{\@lofpagetrue}
\DeclareOption{loppage}{\@loppagetrue}

%% 定义附录在目录中显示的相关选项
\DeclareOption{appendixintoc}{\@appendixintoctrue}    %% 显示附录在目录中（默认）
\DeclareOption{noappendixintoc}{\@appendixintocfalse} %% 不显示附录在目录中

%% 定义 URL 字体选项
\DeclareOption{urltt}{\@urltttrue\@urlrmfalse\@urlsffalse}  %% 使用等宽字体
\DeclareOption{urlsf}{\@urlsftrue\@urlttfalse\@urlrmfalse}  %% 使用无衬线字体
\DeclareOption{urlrm}{\@urlrmtrue\@urlttfalse\@urlsffalse}  %% 使用衬线字体

%% 定义图形边框选项
\DeclareOption{boxfig}{\@boxfigtrue}    %% 添加图形边框
\DeclareOption{noboxfig}{\@boxfigfalse} %% 不添加图形边框

%% 禁用不需要的字体大小选项，确保字体大小统一
\DeclareOption{10pt}{\OptionNotUsed}
\DeclareOption{11pt}{\OptionNotUsed}
\DeclareOption{12pt}{\OptionNotUsed}

%% 设置默认选项，如果用户未指定，将使用这些选项
\ExecuteOptions{times,urltt,noboxfig}
%% 处理所有选项
\ProcessOptions

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 2. 加载必要的宏包和字体设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 用于修改命令的宏包
\RequirePackage{xpatch}
%% 设置输入编码为 UTF-8
\RequirePackage[utf8]{inputenc}
%% 设置输出字体编码为 T1
\RequirePackage[T1]{fontenc}

%% 设置字体：加载 Times、Helvetica 和等宽字体
%% newtxtext 和 newtxmath 提供改进的 Times 字体支持
\RequirePackage{newtxtext,newtxmath}
%% 加载 Helvetica 字体（无衬线字体）
\RequirePackage{helvet}
%% 提供大小写转换命令
\RequirePackage{textcase}
%% 设置默认的等宽字体为 Latin Modern Typewriter
%% \renewcommand{\ttdefault}

%% 设置字体：加载 Times New Roman、Arial 和等宽字体


%% 根据用户选择的字体，设置文档类和默认字体
\if@timesthesis
%% 如果选择了 Times 字体，使用 12pt 字号
\LoadClass[a4paper,oneside,12pt]{book}
\else
%% 如果选择了 Arial 字体，使用 11pt 字号，并设置默认字体为无衬线字体
\LoadClass[a4paper,oneside,11pt]{book}
\renewcommand\familydefault{\sfdefault}
\fi
%% 恢复默认字体大小
%% \normalsize

%% 检测是否使用 pdfLaTeX
\RequirePackage{ifpdf}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 3. 页面布局和图形设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 加载图形处理宏包
\RequirePackage{graphicx}
%% 设置页面边距和尺寸
\RequirePackage[a4paper,top=25mm,bottom=25mm,left=40mm,right=25mm,footskip=15mm]{geometry}
\setlength{\parindent}{0pt} %% 全局去掉段落首行缩进

%% 如果使用 pdfLaTeX，设置 PDF 压缩级别为 9（最高压缩）
\ifpdf\pdfcompresslevel=9\else\fi

%% 处理子图的宏包，修复图目录（LoF）中的超链接问题
\RequirePackage[list=on,listformat=simple,subrefformat=simple,labelformat=simple]{subcaption}
%% 设置子图编号格式为 (a)、(b)、(c) 等
\renewcommand\thesubfigure{(\alph{subfigure})}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 4. 语言设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 设置主要语言为英语，不设置全局马来语
\RequirePackage[english]{babel}
%% 加载 translations 包以支持在特定环境中使用马来语
\RequirePackage{translations}

%% 定义马来语摘要所需的文本
\DeclareTranslationFallback{ABSTRAK}{ABSTRAK}
\DeclareTranslation{English}{ABSTRAK}{ABSTRAK}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 5. 行距和段落设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 设置默认行距为双倍行距
%% 如果需要单倍行距的段落，可以使用 singlespace 环境
\RequirePackage[nodisplayskipstretch]{setspace}
\linespread{2} %% 这是双倍行距的标准设置，但不够准确
%% 更精确的双倍行距设置，Times 字体使用 1.655，其他字体使用 1.618
\linespread{1.75}

%% 防止孤行和寡行（段落开头或结尾少于 2 行）
%% 默认情况下，防止孤行（段落末尾只有一行）
\RequirePackage[defaultlines=2]{nowidow}
\setnoclub  %% 防止孤行
%% 如果需要防止寡行（段落开头只有一行），可以使用 \setnowidow

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 6. 数学符号和公式支持
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 加载数学宏包，提供数学环境和符号
%% 注意：由于 newtxmath 已经包含了 amssymb 的功能，因此不再需要 amssymb
\RequirePackage{amsmath,textcomp}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 7. 定义论文的关键信息
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 论文的马来文标题
\def\titlems#1{\gdef\@titlems{#1}}
%% 如果未提供马来文标题，给出警告
\def\@titlems{\@latex@warning@no@line{No \noexpand\titlems given}}

%% 学位类型：硕士或博士
\def\degreetype#1{\gdef\@degreetype{#1}}
%% 如果未提供学位类型，给出警告
\def\@degreetype{\@latex@warning@no@line{No \noexpand\degreetype given}}

%% 论文提交的月份和年份
\def\submitmonth#1{\gdef\@submitmonth{#1}}
\def\@submitmonth{\@latex@warning@no@line{No \noexpand\submitmonth given}}
\def\submityear#1{\gdef\@submityear{#1}}
\def\@submityear{\@latex@warning@no@line{No \noexpand\submityear given}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 8. 封面页的生成
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 定义生成封面页的命令
\newcommand\makecover{%
    \begin{titlepage}
    \centering
    \fontsize{16pt}{18pt}\selectfont\bfseries%

    %% 设置标题的行距和位置
    \begingroup
    \if@singlespacetitle\singlespacing\fi %% 如果选择了单倍行距标题，设置行距
    \vspace*{18mm}                        %% 调整标题与顶部的距离
    \fontsize{16pt}{18pt}\selectfont%
    \MakeTextUppercase{\@title}\par       %% 论文标题，大写
    \endgroup

    %% 弹性垂直空白，使内容居中
    \vspace*{\stretch{1}}

    %% 作者姓名和学号
    \MakeTextUppercase{\@author}\par        %% 作者姓名，大写

    %% 弹性垂直空白，使内容居下
    \vspace*{\stretch{1}}
    \vfill                                  %% 弹性垂直空白

    %% 学位类型和学校名称
    \fontsize{16pt}{18pt}\selectfont%
    \MakeTextUppercase{\@degreetype}\par    %% 学位类型，大写
    UNIVERSITY UTARA MALAYSIA\par           %% 学校名称

    %% 提交日期
    \@submitmonth\ \@submityear\par
    \end{titlepage}

    % %% 第二页

    % %% 设置封面页的样式
    % \thispagestyle{empty}{\centering\bfseries
    % \begingroup
    % \if@singlespacetitle\singlespacing\fi
    %     \fontsize{14pt}{16pt}\selectfont
    %     \MakeTextUppercase{\@title}\par
    %     \endgroup

    %     %% 垂直弹性空白
    %     \vspace*{\stretch{2}}

    %     %% "by" 部分
    %     \begingroup
    %     \fontsize{14pt}{16pt}\selectfont%
    %     \MakeTextUppercase by\par
    %     \endgroup


    %     %% 作者姓名
    %     \begingroup
    %     \fontsize{14pt}{16pt}\selectfont%
    %     \MakeTextUppercase{\@author}\par
    %     \endgroup

    %     %% 垂直弹性空白
    %     \vspace*{\stretch{2}}

    %     %% 提交声明
    %     \begingroup
    %     \singlespacing
    %     \fontsize{12pt}{14pt}\selectfont%
    %     A thesis submitted to School of Computer,\\
    %     Universiti Utara Malaysia,\\
    %     in fulfillment of the requirement for the\\
    %     Degree of Doctor of Philosophy\\
    %     \endgroup
    % }
    \clearpage
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 9. 摘要环境的定义
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 英文摘要环境
\newenvironment{EnAbstract}{
    \titlespacing*{\chapter}{0pt}{-50pt}{0pt}
    \titleformat{\chapter}[display]{\filcenter\bfseries}{\fontsize{14pt}{16pt}\selectfont\MakeTextUppercase{\chaptername{} \thechapter}}{-1em}{\linespread{2}\bfseries\fontsize{14pt}{16pt}\selectfont\MakeTextUppercase}
    \setlength{\parskip}{1em} %% 设置段落间距
    \chapter[\abstractname]{}
    {\centering\fontsize{14pt}{16pt}\bfseries\selectfont ABSTRACT\\[2em]} %% 增加标题与正文间的间距
    }{
    \ignorespacesafterend
}

%% 马来文摘要环境（不依赖全局语言设置）
\newenvironment{MsAbstract}{
    \titlespacing*{\chapter}{0pt}{-50pt}{0pt}
    \titleformat{\chapter}[display]{\filcenter\bfseries}{\fontsize{14pt}{16pt}\selectfont\MakeTextUppercase{\chaptername{} \thechapter}}{-1em}{\linespread{2}\bfseries\fontsize{14pt}{16pt}\selectfont\MakeTextUppercase}
    \setlength{\parskip}{1em} %% 设置段落间距
    \chapter[\GetTranslation{ABSTRAK}]{}
    {\centering\fontsize{14pt}{16pt}\bfseries\selectfont \GetTranslation{ABSTRAK}\\[2em]} %% 增加标题与正文间的间距
    }{
    \ignorespacesafterend
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 10. 致谢
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newenvironment{EnAcknowledgement}{
    \titlespacing*{\chapter}{0pt}{-50pt}{0pt}
    \titleformat{\chapter}[display]{\filcenter\bfseries}{\fontsize{14pt}{16pt}\selectfont\MakeTextUppercase{\chaptername{} \thechapter}}{-1em}{\linespread{2}\bfseries\fontsize{14pt}{16pt}\selectfont\MakeTextUppercase}
    \setlength{\parskip}{1em} %% 设置段落间距
    \chapter[Acknowledgement]{}
    {\centering\fontsize{14pt}{16pt}\bfseries\selectfont ACKNOWLEDGEMENT\\[2em]} %% 正文标题
    }{
    \ignorespacesafterend
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 11. 目录和章节标题格式设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 包含目录到目录中（使目录也出现在目录中）
\RequirePackage{tocbibind}

%% 用于将数字转换为文字（如将章节编号转换为文字形式）
\RequirePackage{fmtcount}
%% 定义命令，将数字转换为文字
\newcommand{\formatchapnum}[1]{\NUMBERstring{#1}}

%% 设置章节标题格式
\RequirePackage{titlesec}

%% 章节标题格式（Chapter）
\titleformat{\chapter}[display]
{
    \filcenter\bfseries                %% 居中、加粗
}
{
    \fontsize{14pt}{16pt}\selectfont   %% 章节编号的字体大小
    \MakeTextUppercase{\chaptername{}\space%
    \if@chapnumwords
    \formatchapnum{chapter}        %% 如果选择了文字章节编号，则转换编号为文字
    \else
    \thechapter                    %% 否则，使用数字编号
        \fi
    }
}
{-1em}                               %% 章节编号与标题之间的间距
{
    \begingroup
    \linespread{1.75}                  %% 使用 1.75 倍行距
    \bfseries\fontsize{14pt}{16pt}\selectfont\MakeTextUppercase
}
[\endgroup]

%% 调整章节标题与上方内容的间距
%% 参数依次为：左边距、与上方内容的垂直间距、与下方内容的垂直间距
\titlespacing*{\chapter}{0pt}{-50pt}{\baselineskip}

%% 节标题格式（Section），如 4.1
\titleformat{\section}[hang]{\bfseries\normalsize}{\thesection}{6pt}{}
%% 调整节标题的上下间距
\titlespacing*{\section}{0pt}{*3}{*1.5}

%% 小节标题格式（Subsection），如 4.1.1
\titleformat{\subsection}[hang]{\bfseries\normalsize}{\thesubsection}{6pt}{}
%% 调整小节标题的上下间距
\titlespacing*{\subsection}{0pt}{*3}{*1.5}

%% 子小节标题格式（Subsubsection），如 4.1.1(a)
%% 自定义子小节的编号格式
\renewcommand\thesubsubsection{\thesubsection(\alph{subsubsection})}
\titleformat{\subsubsection}[hang]{\bfseries}{\thesubsubsection}{6pt}{}
%% 调整子小节标题的上下间距
\titlespacing*{\subsubsection}{0pt}{*3}{*1.5}

%% 使章节后的第一段首行缩进
%% 默认情况下，LaTeX 不会缩进章节后的第一段，此处加载 indentfirst 包来改变这一行为
\RequirePackage{indentfirst}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 12. 目录、插图、表格、图版和附录列表的格式设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 加载 tocloft 包，用于自定义目录和列表的格式
\RequirePackage[titles,subfigure]{tocloft}

%% 设置目录的深度，控制目录中显示的章节层级
\newcounter{lofdepth}
\newcounter{lotdepth}
\setcounter{lofdepth}{2}       %% 插图目录深度
\setcounter{lotdepth}{2}       %% 表格目录深度
\setcounter{secnumdepth}{3}    %% 章节编号深度
\setcounter{tocdepth}{3}       %% 目录深度


%% 定义图版列表（List of Plates）
\newcommand{\listplatename}{List of Plates}
\newlistof[chapter]{plate}{lop}{\listplatename}
%% 定义显示图版列表的命令
\newcommand\listofplates{\begingroup
\tocfile{\listplatename}{lop}
\endgroup}

%% 定义附录列表（List of Appendices）
\newcommand{\listappendicesname}{List of Appendices}
\newlistof{appendix}{app}{\listappendicesname}
%% 定义附录章节命令，在附录中使用 \appchapter 而不是 \chapter
\newcommand{\appchapter}[1]{\chapter{#1}%
\addcontentsline{app}{appendix}%
{\protect\numberline{\thechapter}#1}\par}
%% 定义显示附录列表的命令
\renewcommand{\listofappendix}{\begingroup
\tocfile{\listappendicesname}{app}
\endgroup}

%% 设置目录中的点线间隔和页码宽度
\renewcommand\cftdotsep{1}                  %% 点线间隔
\cftsetrmarg{2.6pc plus1fil}                %% 右边距
\cftsetpnumwidth{2pc}                       %% 页码宽度

%% 设置目录的行距为单倍行距，以节省空间
\pretocmd{\@starttoc}{\begingroup\singlespacing}{}{}
\apptocmd{\@starttoc}{\endgroup}{}{}

%% 设置目录中各级标题之间的垂直间距
\setlength\cftbeforepartskip{\baselineskip}
\setlength\cftbeforechapskip{\baselineskip}
\setlength\cftbeforesecskip{\baselineskip}
\setlength\cftbeforesubsecskip{\baselineskip}
\setlength\cftbeforesubsubsecskip{\baselineskip}
\setlength\cftbeforefigskip{\baselineskip}
\setlength\cftbeforesubfigskip{\baselineskip}
\setlength\cftbeforetabskip{\baselineskip}
\setlength\cftbeforeplateskip{\baselineskip}
\setlength\cftbeforeappendixskip{\baselineskip}

%% 设置目录中各级标题的缩进
\cftsetindents{sec}{0pt}{2.5pc}          %% 节
\cftsetindents{subsec}{2.5pc}{3.05pc}    %% 小节
\cftsetindents{subsubsec}{5.45pc}{4.05pc}%% 子小节

%% 设置目录中部分（Part）的格式
\renewcommand\cftpartfont{}                            %% 部分标题字体
\renewcommand\cftpartpagefont{\bfseries\normalsize}    %% 部分页码字体
\renewcommand\cftpartdotsep{1}                         %% 部分点线间隔
\renewcommand\cftpartleader{\normalfont\cftdotfill{\cftpartdotsep}} %% 部分点线样式

%% 设置目录中章节（Chapter）的格式
\renewcommand\cftchapfont{}                            %% 章节标题字体
\renewcommand\cftchappagefont{\bfseries\normalsize}    %% 章节页码字体
\renewcommand\cftchapdotsep{1}                         %% 章节点线间隔
\renewcommand\cftchapleader{\bfseries\cftdotfill{\cftchapdotsep}} %% 章节点线样式
\renewcommand\cftchappresnum{\MakeTextUppercase{\chaptername} }   %% 章节前缀，如 "Chapter"

%% 根据选项设置章节编号后缀
\if@tocchapnumwords
%% 如果目录中章节编号使用文字表示，添加冒号后缀
\renewcommand\cftchapaftersnum{:\space}
\else
%% 如果使用数字编号，添加空格
\renewcommand\cftchapaftersnum{\space\;}
\fi

%% 定义临时长度变量，用于计算章节编号的宽度
\newlength\tmplength

%% 设置插图列表（List of Figures）的格式
\renewcommand\cftfigpresnum{Figure }                   %% 插图前缀
\cftsetindents{fig}{0pt}{6.2pc}                        %% 缩进设置
\renewcommand\cftfigdotsep{1}                          %% 点线间隔
\renewcommand\cftfigleader{\normalfont\cftdotfill{\cftchapdotsep}} %% 点线样式


%% 设置子图列表的格式
\renewcommand\cftsubfigpresnum{Figure }                %% 子图前缀
\cftsetindents{subfig}{0pt}{6.2pc}                     %% 缩进设置
\renewcommand\cftsubfigdotsep{1}                       %% 点线间隔
\renewcommand\cftsubfigleader{\normalfont\cftdotfill{\cftchapdotsep}} %% 点线样式

%% 设置表格列表（List of Tables）的格式
\renewcommand\cfttabpresnum{Table }                    %% 表格前缀
\cftsetindents{tab}{0pt}{6.2pc}                        %% 缩进设置
\renewcommand\cfttabdotsep{1}                          %% 点线间隔
\renewcommand\cfttableader{\normalfont\cftdotfill{\cftchapdotsep}} %% 点线样式


%% 设置图版列表（List of Plates）的格式
\renewcommand\cftplatepresnum{Plate }                  %% 图版前缀
\cftsetindents{plate}{0pt}{6.2pc}                      %% 缩进设置
\renewcommand\cftplatedotsep{1}                        %% 点线间隔
\renewcommand\cftplateleader{\normalfont\cftdotfill{\cftchapdotsep}} %% 点线样式

%% 设置附录列表（List of Appendices）的格式
\renewcommand\cftappendixpresnum{Appendix }            %% 附录前缀
\cftsetindents{appendix}{0pt}{6.2pc}                   %% 缩进设置
\cftpagenumbersoff{appendix}                           %% 关闭附录列表中的页码显示

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 13. 章节标题的特殊处理（大写等）
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 保存原始的 \@chapter 命令
\let\old@chapter\@chapter

%% 根据选项设置章节标题的格式，特别是目录中的显示
\if@tocchapnumwords%
%% 如果目录中的章节编号使用文字表示
\patchcmd{\l@chapter}% <cmd>
{\leavevmode}% <search>
{\leavevmode%
\renewcommand{\numberline}[1]{\hbox{\@cftbsnum ##1\@cftasnum}\@cftasnumb}}% <replace>
{}{}% <success><failure>
%% 修补章节标题，使用文字编号并大写标题
\xpatchcmd{\@chapter}{\numberline{\thechapter}#1}
{\numberline{\texorpdfstring{\expandafter\formatchapnum{chapter}}{\thechapter}}\texorpdfstring{\MakeTextUppercase{#1}}{#1}}
{}{\PackageWarning{uumthesis}{Couldn't patch chapter.}}
\else
%% 如果目录中的章节编号使用数字表示
%% 修补章节标题，使用数字编号并大写标题
\xpatchcmd{\@chapter}{\numberline{\thechapter}#1}
{\numberline{\thechapter}\texorpdfstring{\MakeTextUppercase{#1}}{#1}}
{}{\PackageWarning{uumthesis}{Couldn't patch chapter.}}
\fi

%% 修补章节在目录中的显示，使其标题大写
\xpatchcmd{\@chapter}{\addcontentsline{toc}{chapter}{#1}\fi\chaptermark{#1}}
{\addcontentsline{toc}{chapter}{\texorpdfstring{\MakeTextUppercase{#1}}{#1}}\fi\chaptermark{#1}}
{}{\PackageWarning{uumthesis}{Couldn't patch chapter.}}

%% 修补章节标题的显示，使其标题大写
\xpatchcmd{\@chapter}{\@makechapterhead{#2}}
{\@makechapterhead{\texorpdfstring{\MakeTextUppercase{#2}}{#1}}}
{}{\PackageWarning{uumthesis}{Couldn't patch chapter.}}

%% 移除章节与插图和表格目录之间的额外间距
\xpatchcmd{\@chapter}{\addtocontents{lof}{\protect\addvspace{10\p@}}}
{}{}{\PackageWarning{uumthesis}{Couldn't patch chapter.}}

\xpatchcmd{\@chapter}{\addtocontents{lot}{\protect\addvspace{10\p@}}}
{}{}{\PackageWarning{uumthesis}{Couldn't patch chapter.}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 14. 页眉和页脚设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 设置页面风格为 plain，即无页眉，页码在页面底部居中
\pagestyle{plain}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 15. 自定义浮动环境（图表等）
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 加载 rotfloat 包，允许旋转浮动对象
\RequirePackage{rotfloat}
%% 设置表格浮动对象的样式为顶部对齐
\floatstyle{plaintop}\restylefloat{table}
%% 根据选项，设置图形浮动对象的样式
\if@boxfig
\floatstyle{boxed}    %% 如果选择了 boxfig 选项，使用带边框的样式
\else
\floatstyle{plain}    %% 否则，使用默认样式
\fi
\restylefloat{figure}

%% 定义图版浮动环境
\newfloat{plate}{htbp}{lop}[chapter]
\floatname{plate}{Plate}              %% 设置浮动对象名称为 "Plate"
\floatstyle{plain}\restylefloat{plate}%% 设置浮动对象样式
\def\theHplate{\arabic{plate}}        %% 设置图版的 Hyperref 引用格式

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 16. 自定义列表环境
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 加载 enumitem 包，用于自定义列表格式
\RequirePackage{enumitem}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 17. URL 排版支持
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 加载 url 包，用于正确排版 URL
\RequirePackage{url}
%% 根据选项设置 URL 的字体样式
\if@urlrm
\urlstyle{rm}    %% 使用衬线字体
\else
\if@urltt
\urlstyle{tt}  %% 使用等宽字体
\else
\urlstyle{sf}  %% 使用无衬线字体
\fi
\fi

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 18. 缩略词支持
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 加载 acronym 包，用于管理缩略词
\RequirePackage{acronym}
%% 设置缩略词的字体样式
\renewcommand*{\acfsfont}[1]{\rmfamily #1}
\renewcommand*{\acsfont}[1]{\rmfamily #1}
\renewcommand*{\acffont}[1]{\rmfamily #1}
%% 定义一个布尔变量，判断是否在缩略词列表中
\newif\if@in@acrolist

%% 添加新命令 \LU，用于在缩略词列表中控制大小写
%% 当在缩略词列表中时，使用大写；否则，使用小写
%% 参考：https://tex.stackexchange.com/questions/70875/
\AtBeginEnvironment{acronym}{\@in@acrolisttrue}
\newrobustcmd{\LU}[2]{\if@in@acrolist#1\else#2\fi}

%% 适应新版 acronym.sty 的更改，确保兼容性
\@ifpackagelater{acronym}{2014/08/01}
{%
%% 新版 acronym.sty 使用以下方式设置标签字体
    \renewcommand*{\aclabelfont}[1]{\textbf{\acsfont{#1}}}
}
{%
%% 旧版 acronym.sty 的兼容性设置
    \renewenvironment{AC@deflist}[1]%
    {\ifAC@nolist%
    \else%
    \raggedright\begin{list}{}%
    {\settowidth{\labelwidth}{\textbf{\textrm{#1}}}%
    \setlength{\leftmargin}{\labelwidth}%
    \addtolength{\leftmargin}{\labelsep}%
    \renewcommand{\makelabel}{\bflabel}}%
                    \fi}%
                        {\ifAC@nolist%
                    \else%
    \end{list}%
        \fi}
}%

%% 调整缩略词列表的间距，移除项目之间的空白
\patchcmd{\AC@deflist}{\setlength{\leftmargin}{\labelwidth}}
{\setlength{\leftmargin}{\labelwidth}\setlength\itemsep{0pt}}
{}{}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 19. 表格支持
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 加载与表格相关的宏包
\RequirePackage{tabularx,colortbl,dcolumn}
%% tabularx：支持自动调整列宽的表格
%% colortbl：支持表格颜色
%% dcolumn：对齐数字列

%% 加载 caption 宏包
\RequirePackage{caption}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 20. 表格设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 设置表格标题和内容的间距
\renewcommand{\arraystretch}{1.75} %% 设置表格的行间距

%% 全局设置 caption 样式
\captionsetup{
    justification=raggedright, %% 左对齐
    singlelinecheck=false,     %% 即使是单行标题也不居中
    labelfont={bf},            %% 表格序号加粗，非斜体
    textfont={it},             %% 仅 caption 标题为斜体
    skip=0.5\baselineskip      %% 标题与表格之间的间距（可以调整）
}

%% 针对 table 环境的单独设置
\captionsetup[table]{
    labelsep=newline,          %% 表格序号与标题换行
    format=plain,              %% 保持标题的标准格式
    textfont={it}              %% 表格标题斜体
}

%% 针对 figure 环境的单独设置，标题放在上方
\captionsetup[figure]{
    position=above,            %% 标题放在图片上方
    labelsep=newline,          %% 图片序号与标题换行
    justification=raggedright, %% 标题左对齐
    labelfont={bf},            %% 图片序号加粗
    textfont={it},             %% 标题内容为斜体
    skip=0.5\baselineskip      %% 标题与图片的间距
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 21. 表格横向
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 自动在 table 环境前后添加一行间距
\preto\table{\vspace{\baselineskip}} %% 在每个表格前插入一行间距
\appto\endtable{\vspace{\baselineskip}} %% 在每个表格后插入一行间距

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 22. 参考文献样式设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 默认加载 apacite 包，使用 APA 第 6 版引用样式
\RequirePackage[natbibapa]{apacite}
%% 设置参考文献条目之间的间距
\setlength\bibsep{1em}
%% 设置参考文献的悬挂缩进
\setlength\bibhang{1.5em}
%% 设置参考文献部分的行距为单倍行距
%% \renewcommand\bibfont{\singlespacing}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 23. 多重参考文献，用于生成个人发表论文列表
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 加载 multibib 包，支持多重参考文献列表
%% \RequirePackage[resetlabels]{multibib}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 24. 前言部分的设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 调整前言部分的格式和目录显示
\apptocmd{\frontmatter}{%
% 设置目录中的文本对齐方式和松散度
    \addtocontents{toc}{\protect\raggedright\protect\sloppy}
    % 如果选择了在目录顶部添加 "Page" 标签，则添加
    \if@tocpage
    \addtocontents{toc}{\protect\hfill{\protect\bfseries Page}\\}
    \fi
% 对插图目录（LoF）进行相同的处理
    \addtocontents{lof}{\protect\raggedright\protect\sloppy}
    \if@lofpage
    \addtocontents{lof}{\protect{\protect\bfseries FIGURE}\hfill{\protect\bfseries TITLE}\hfill{\protect\bfseries PAGE}\\}
    \fi
% 对表格目录（LoT）进行相同的处理
    \addtocontents{lot}{\protect\raggedright\protect\sloppy}
    \if@lotpage
    \addtocontents{lot}{\protect{\protect\bfseries TABLE}\hfill{\protect\bfseries TITLE}\hfill{\protect\bfseries PAGE}\\}
    \fi
% 对图版目录（LoP）进行相同的处理
    \addtocontents{lop}{\protect\raggedright\protect\sloppy}
    \if@loppage
    \addtocontents{lop}{\protect\hfill{\protect\bfseries Page}\\}
    \fi

% 如果使用 pdfLaTeX，则插入一个 "Front Matter" 书签
    \ifpdf
    \pdfbookmark[-1]{Front Matter}{front}
    \else\fi
% 设置章节编号为阿拉伯数字
    \renewcommand{\thechapter}{\arabic{chapter}}
    % 设置章节标题的间距
    \titlespacing*{\chapter}{0pt}{-32pt}{\baselineskip}
}{}{}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 25. 主体部分的设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 调整主体部分的格式和目录显示
\pretocmd{\mainmatter}{%
% 设置目录中章节之间的垂直间距
    \addtocontents{toc}{\protect\setlength{\protect\cftbeforechapskip}{\baselineskip}}
    % 设置目录中章节标题的字体为加粗
    \addtocontents{toc}{\protect\renewcommand\protect\cftchapfont{\protect\bfseries}}
    % 计算章节编号的宽度
    \settowidth{\tmplength}{\bfseries\MakeTextUppercase{\chaptername\space N}\cftchapaftersnum}
    % 根据章节编号是否使用文字，设置目录中章节编号的宽度
    \if@tocchapnumwords
    \addtocontents{toc}{\protect\setlength{\cftchapnumwidth}{0pt}}
    \else
    \addtocontents{toc}{\protect\setlength{\cftchapnumwidth}{\the\tmplength}}
    \fi
% 设置章节标题的间距
    \titlespacing*{\chapter}{0pt}{-50pt}{\baselineskip}
}{}{}

%% 在 PDF 中添加主章节的书签
\apptocmd{\mainmatter}{
    \ifpdf\pdfbookmark[-1]{Main Chapters}{main}\else\fi
}{}{}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 26. 附录部分的设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 定义附录在目录中的名称
\newcommand{\appendixtocname}{Appendices}
%% 调整附录部分的格式和目录显示
\pretocmd{\appendix}{
    \clearpage
    %% 在目录中关闭部分（Part）和章节（Chapter）的页码显示
    \addtocontents{toc}{\protect\cftpagenumbersoff{part}}
    \addtocontents{toc}{\protect\cftpagenumbersoff{chapter}}

    %% 根据用户选择决定是否显示附录在目录中
    \if@appendixintoc
    %% 设置目录中章节之间的垂直间距
    \addtocontents{toc}{\protect\setlength{\protect\cftbeforechapskip}{\baselineskip}}
    %% 设置目录中章节标题的字体为正常字体
    \addtocontents{toc}{\protect\renewcommand\protect\cftchapfont{\protect\mdseries}}
    %% 在目录中添加 "Appendices" 部分
    \phantomsection\addcontentsline{toc}{part}{\texorpdfstring{\bfseries\appendixtocname}{\appendixtocname}}
    \else
    %% 不显示附录在目录中
    \addtocontents{toc}{\protect\setcounter{tocdepth}{-10}}
    \fi

    \thispagestyle{empty}
    \vspace*{\stretch{1}}
    \begin{center}
    {\Huge\bfseries\MakeTextUppercase{\appendixtocname}}
    \end{center}
    \vspace*{\stretch{2}}
    %% 恢复原始的 \@chapter 命令
    \let\@chapter\old@chapter
    %% 在目录中将章节前缀更改为 "Appendix"
    \addtocontents{toc}{\protect\renewcommand{\protect\cftchappresnum}{\protect\appendixname\protect\space}}
    %% 计算章节编号的宽度
    \settowidth{\tmplength}{\bfseries\appendixname\space N\cftchapaftersnum}
    \addtocontents{toc}{\protect\setlength{\cftchapnumwidth}{\the\tmplength}}
    %% 将章节名称更改为 "Appendix"
    \renewcommand\chaptername{\appendixname}
    %% 将章节编号格式从数字转换为字母（A、B、C...）
    \patchcmd{\formatchapnum}{\NUMBERstring}{\Alph}{}{}
}{}{}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 27. 伪标题支持（不编号但格式化的标题）
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 基本的伪标题命令（不进入目录，不编号）
\newcommand{\subsubfake}[1]{
    \vspace{1em}%
    \noindent\textbf{#1}\par\vspace{0.5em}%
}

%% 扩展的伪标题命令（可选择性地进入目录）
\newcommand{\subsubfakewithentry}[2][]{%
    \vspace{1em}%
    \noindent\textbf{#2}\par\vspace{0.5em}%
    \ifx
        \\#1\\%
    % 如果没有可选参数，不添加目录条目
    \else
    % 如果提供了可选参数，将其作为目录条目
        \addcontentsline{toc}{subsubsection}{#1}%
    \fi
}

%% 定义带有特定样式的伪标题命令
\newcommand{\styledsubsubfake}[1]{%
    \vspace{1em}%
    \noindent{\bfseries\normalsize #1}\par\vspace{0.5em}%
}

%% 参数化伪标题命令，允许自定义样式
\newcommand{\customsubsubfake}[2][]{%
% #1 是可选样式参数，默认为空
% #2 是标题文本
    \vspace{1em}%
    \noindent{%
        \ifx
            \\#1\\%
            \bfseries % 默认样式
        \else
            #1 % 自定义样式
        \fi
        #2%
    }\par\vspace{0.5em}%
}

%% 定义从属于当前小节的伪标题
\newcommand{\relatedsubsubfake}[1]{%
    \vspace{1em}%
    \noindent{\bfseries\normalsize\thesubsection.~#1}\par\vspace{0.5em}%
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 28. 目录中标题大写等设置
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% 如果选择了在目录中将前置部分标题大写
\if@tocCAPSfront
\renewcommand{\cftchapfont}{\bfseries}
%% 修补章节在目录中的显示，使其标题大写
\xpatchcmd{\@chapter}{\addcontentsline{toc}{chapter}{#1}}
{\addcontentsline{toc}{chapter}{\texorpdfstring{\MakeTextUppercase{#1}}{#1}}}
{}{\PackageWarning{uumthesis}{无法修补前言章节}}
%% 设置英文目录中的部分标题为大写
\addto\captionsenglish{
    \renewcommand\contentsname{\texorpdfstring{TABLE OF CONTENTS}{Table of Contents}}
    \renewcommand\listfigurename{\texorpdfstring{LIST OF FIGURES}{List of Figures}}
    \renewcommand\listtablename{\texorpdfstring{LIST OF TABLES}{List of Tables}}
    \renewcommand\listplatename{\texorpdfstring{LIST OF PLATES}{List of Plates}}
    %% 添加更改附录列表格式的选项
    \renewcommand\listappendicesname{\texorpdfstring{LIST OF APPENDICES}{List of Appendices}}
    \renewcommand\abstractname{\texorpdfstring{ABSTRACT}{Abstract}}
}
\else
%% 如果未选择大写，则使用默认标题
\addto\captionsenglish{
    \renewcommand\contentsname{Table of Contents}
}
\fi

%% 如果选择了在目录中将"参考文献"标题大写
\if@tocCAPSref
\AtBeginDocument{
    \renewcommand\bibname{\texorpdfstring{REFERENCES}{References}}
}
\else
\AtBeginDocument{
    \renewcommand{\bibname}{References}
}
\fi

%% 如果选择了在目录中将"附录"标题大写
\if@tocCAPSapp
\AtBeginDocument{
    \renewcommand\appendixtocname{\texorpdfstring{APPENDICES}{Appendices}}
}
\fi

%% 文件结束
\endinput