# 共享字库目录

本目录存放仓库内全部 LaTeX 模板共用的字体文件，由 [`../sztu-fonts.sty`](../sztu-fonts.sty) 统一按相对路径加载，编译时不依赖宿主机系统字库，在 Windows、macOS、Linux 与 Overleaf 下呈现一致版式。

## 内置开源字库清单

| 文件 | 字族 | 许可协议 |
| :--- | :--- | :--- |
| `FandolSong-Regular.otf`、`FandolSong-Bold.otf` | 宋体（常规 / 粗体） | GPLv3 + Font Exception |
| `FandolKai-Regular.otf` | 楷体 | GPLv3 + Font Exception |
| `FandolHei-Regular.otf`、`FandolHei-Bold.otf` | 黑体（常规 / 粗体） | GPLv3 + Font Exception |
| `FandolFang-Regular.otf` | 仿宋 | GPLv3 + Font Exception |
| `texgyretermes-*.otf`（Regular / Bold / Italic / BoldItalic） | 西文衬线体（Times 度量兼容） | GUST Font License |

## 本地自定义字库覆盖

若本机备有 `simsun.ttc`、`simkai.ttf`、`simhei.ttf`、`simfang.ttf` 与 `times*.ttf` 等字库文件并希望优先调用，可任选以下方式之一：

1. 将字体文件直接放入本目录（`template/fonts/`），宏包会优先检测并加载；
2. 将字体文件放于任意本地目录，并在文档 `main.tex` 的 `\usepackage{...}` 之前加入：

```tex
\def\sztuFontPathOverride{/path/to/your/fonts/}
```
