# PhD Thesis: Dynamic Verifiable Secret Sharing Privacy Protection Algorithm

**Author**: Shan Yingqing  
**University**: Universiti Utara Malaysia  
**Program**: Doctor of Philosophy in Digital Economy and Financial Technology  
**Year**: 2025

## Project Structure

```
├── frontmatter/                 # 前言部分
│   ├── abstracts/              # 多语言摘要
│   │   ├── chinese.tex         # 中文摘要
│   │   ├── english.tex         # 英文摘要
│   │   └── malay.tex           # 马来文摘要
│   ├── acknowledgements/       # 致谢
│   │   ├── chinese.tex         # 中文致谢
│   │   └── english.tex         # 英文致谢
│   └── lists/                  # 列表
│       ├── abbreviations.tex   # 符号表
│       ├── acronymlist.tex     # 缩略词表
│       └── glosslist.tex       # 术语表
├── chapters/                   # 主要章节
│   ├── 01-introduction/        # 第一章：引言
│   ├── 02-literature-review/   # 第二章：文献综述
│   ├── 03-methodology/         # 第三章：研究方法
│   ├── 04-experimental-validation/ # 第四章：实验验证
│   └── 05-conclusion/          # 第五章：结论
├── backmatter/                 # 后记部分
│   └── appendices.tex          # 附录
├── assets/                     # 资源文件
│   └── images/                 # 图片
├── references/                 # 参考文献
│   └── paper.bib              # 参考文献数据库
├── app/                       # 附录内容
├── main.tex                   # 原始主文档
├── main-restructured.tex      # 重构后主文档
├── main-chapters.tex          # 章节管理系统
└── uumthesis.cls             # UUM论文格式类
```

## Chapter Version Management

Each chapter follows a date-based version control system:

```
chapters/XX-chapter-name/
└── YYYY-MM-DD/                # 版本日期
    ├── zh/                    # 中文版本
    │   └── content.tex
    └── en/                    # 英文版本
        └── content.tex
```

## Compilation

### Using Original Structure
```bash
pdflatex main.tex
biber main
pdflatex main.tex
pdflatex main.tex
```

### Using Restructured Version
```bash
pdflatex main-restructured.tex
biber main-restructured
pdflatex main-restructured.tex
pdflatex main-restructured.tex
```

## Language Support

The thesis supports bilingual compilation (Chinese/English) with automatic language switching. Configure language in the main document:

```latex
\newcommand{\currentlanguage}{chinese}  % or 'english'
```

## Features

- ✅ **Professional Structure**: Organized following academic best practices
- ✅ **Version Control**: Date-based chapter versioning system
- ✅ **Multilingual**: Support for Chinese, English, and Malay
- ✅ **Overleaf Compatible**: Works seamlessly with online LaTeX editors
- ✅ **Modular Design**: Easy to maintain and extend
- ✅ **Automated Management**: Intelligent chapter loading system

## Research Focus

This thesis investigates the application of Dynamic Verifiable Secret Sharing Privacy Protection Algorithm (DVSS-PPA) in e-commerce environments, addressing:

- Privacy protection challenges in e-commerce platforms
- Dynamic threshold management in secret sharing schemes
- Integration of blockchain technology with privacy protection
- Compliance with international data protection regulations (GDPR, CCPA, PIPL)

---

*Last Updated: January 2025*
