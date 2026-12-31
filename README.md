<div align="center">

<img src="template/assets/sztu.png" alt="深圳技术大学校徽" width="84">

# SZTU-TeachDoc-LaTeX

**深圳技术大学教学与教务文档 LaTeX 模板库**

[![Engine](https://img.shields.io/badge/Engine-XeLaTeX-003F88?style=flat-square)](https://www.tug.org/xetex/) [![TeX Live](https://img.shields.io/badge/TeX%20Live-2022%2B-003F88?style=flat-square)](https://www.tug.org/texlive/) [![License](https://img.shields.io/badge/License-MIT-2E6B4E?style=flat-square)](LICENSE)

[目录结构](#仓库结构) · [模板清单](#模板清单) · [快速上手](#三步上手) · [编译与工具](#编译方式与工具脚本) · [大纲配置](#课程教学大纲常用配置) · [问题反馈](#问题反馈) · [许可说明](#开源许可与版权说明)

</div>

本仓库收集并维护深圳技术大学日常教学、教研及教务管理文档的 LaTeX 模板，按业务类别分目录组织。当前收录[《课程教学大纲》](教学文档/课程教学大纲/)模板，版式对照教务部下发的[《课程教学大纲（参考模板）》](template/official_documents/课程教学大纲（参考模板）.docx)编制。

<div align="center">
<table>
  <thead>
    <tr>
      <th align="center">课程教学大纲封面预览</th>
      <th align="center">课程基本信息页预览</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center"><a href="教学文档/课程教学大纲/main.pdf"><img src="template/assets/preview_syllabus_cover.jpg" alt="课程教学大纲封面预览" width="360"></a></td>
      <td align="center"><a href="教学文档/课程教学大纲/main.pdf"><img src="template/assets/preview_syllabus_body.jpg" alt="课程基本信息页预览" width="360"></a></td>
    </tr>
  </tbody>
</table>
<p><a href="教学文档/课程教学大纲/main.pdf"><img src="template/assets/preview_syllabus_grid.jpg" alt="课程教学大纲主要表格与章节版式预览" width="748"></a></p>
<sub>点击预览图或子目录内的 <code>main.pdf</code> 可查阅完整示例成品</sub>
</div>

## 仓库结构

仓库将内容文件与公共样式、构建脚本分离。顶层按文档类别划分目录，日常使用时只需复制对应模板子目录并编辑其中的 `contents/` 文件：

```text
SZTU-TeachDoc-LaTeX/
├── 教学文档/                         # 课程教学与教务归档文档
│   └── 课程教学大纲/                 # 课程教学大纲模板（含 contents/、main.tex、main.pdf）
├── 教研课题/                         # 教改项目申请书、结题报告等（预留分类）
├── 学生工作/                         # 助教与勤工助学记录、学生事务申请表等（预留分类）
├── 汇报演示/                         # 教学与院系专题 Beamer 幻灯片（预留分类）
├── template/                         # 公共宏包（.sty/.cls）、共享字库、校徽素材与官方参考模板
│   ├── sztu-fonts.sty                # 全仓库模板共享字库加载宏包
│   ├── sztu-syllabus.sty             # 课程教学大纲样式宏包
│   ├── fonts/                        # 共享开源字库目录（宋/楷/黑/仿 + TeX Gyre Termes）
│   ├── assets/                       # 校徽图形与示例预览图
│   └── official_documents/           # 学校官方参考模板文档
└── tools/                            # 跨平台编译、清理、VS Code 初始化与 Overleaf 打包脚本
```

| 路径 | 职责 | 编辑建议 |
| :--- | :--- | :---: |
| `<类别>/<模板名>/contents/*.tex` | 文档元数据、章节正文与表格数据 | **用户编辑** |
| `<类别>/<模板名>/main.tex` | 单份文档编译入口与模式开关 | 按需调整 |
| `template/` | 公共样式宏包、共享字库、校徽素材与参考文档 | 保持原样 |
| `tools/` | 跨平台辅助脚本（提供 `.bat` 与 `.sh` 双版本） | 保持原样 |

## 模板清单

| 类别 | 模板路径 | 状态 | 覆盖内容 |
| :--- | :--- | :---: | :--- |
| 教学文档 | [`教学文档/课程教学大纲`](教学文档/课程教学大纲/) | 已发布 | 标准封面、课程基本信息、阅读材料、课堂讲授章节、课内/课外实践与八列实验项目表、分维度教学目标、4/5/6 列教学进度表、纵向与横向考核方式表、课程目标达成度计算矩阵、毕业要求指标点支撑矩阵 |
| 教研课题 | [`教研课题/`](教研课题/) | 预留 | 教育教学研究课题申请书与结题报告 |
| 学生工作 | [`学生工作/`](学生工作/) | 预留 | 勤工助学记录表、学生事务与社团指导申请表 |
| 汇报演示 | [`汇报演示/`](汇报演示/) | 预留 | 课程教学与院系专题 Beamer 幻灯片 |

## 三步上手

1. **准备编译环境**：安装 2022 年及以后版本的 [TeX Live](https://www.tug.org/texlive/)（Windows / Linux，国内可通过[清华大学镜像站](https://mirrors.tuna.tsinghua.edu.cn/CTAN/systems/texlive/Images/)下载 `texlive.iso`）或 [MacTeX](https://www.tug.org/mactex/)（macOS），或直接使用 Overleaf 在线编译。仓库自带共享字库目录 [`template/fonts/`](template/fonts/)，全部模板统一按相对路径加载内置开源字库（Fandol 宋/楷/黑/仿与 TeX Gyre Termes），不依赖操作系统预装字体，四端编译结果一致。
2. **填写课程内容**：进入 [`教学文档/课程教学大纲/contents/`](教学文档/课程教学大纲/contents/)，按序编辑 `00_课程信息.tex` 及各节内容文件（详细命令说明见[《课程教学大纲模板说明》](教学文档/课程教学大纲/README.md)）。
3. **编译生成 PDF**：在仓库根目录运行构建脚本，或在编辑器中直接编译 `main.tex` 生成 `main.pdf`。

## 编译方式与工具脚本

[`tools/`](tools/) 目录同时提供 Windows 批处理脚本（`.bat`）与 macOS / Linux / Git Bash 脚本（`.sh`）。

### Visual Studio Code（推荐桌面环境）

1. 安装扩展 **LaTeX Workshop**（`James-Yu.latex-workshop`），使用 VS Code 打开本仓库根目录。
2. 首次使用时运行一次初始化脚本生成本地 `.vscode/settings.json`：
   - **Windows（CMD / PowerShell / 双击运行）**：`.\tools\setup-vscode.bat`
   - **macOS / Linux / Git Bash**：`bash tools/setup-vscode.sh`
3. 打开任意 `contents/*.tex` 编辑保存（文件首行已通过 `%!TEX root` 指向 `main.tex`），按 <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>B</kbd>（macOS 为 <kbd>⌘</kbd>+<kbd>⌥</kbd>+<kbd>B</kbd>）编译当前模板。

### 命令行构建与清理

```powershell
# Windows（CMD / PowerShell 通用）
.\tools\build.bat                       # 编译仓库内全部模板
.\tools\build.bat 课程教学大纲          # 仅编译路径匹配关键词的模板
.\tools\build.bat --clean 课程教学大纲  # 清理中间文件后重新编译
.\tools\clean.bat                       # 清理全部编译中间文件（保留 PDF）
```

```bash
# macOS / Linux / Git Bash
bash tools/build.sh                       # 编译仓库内全部模板
bash tools/build.sh 课程教学大纲          # 仅编译路径匹配关键词的模板
bash tools/build.sh --clean 课程教学大纲  # 清理中间文件后重新编译
bash tools/clean.sh                       # 清理全部编译中间文件（保留 PDF）
```

### Overleaf 在线平台

1. 运行打包脚本生成剔除示例 PDF 与参考附件后的精简源码包 `SZTU-TeachDoc-LaTeX-Overleaf.zip`：
   - **Windows**：`.\tools\pack-overleaf.bat`
   - **macOS / Linux**：`bash tools/pack-overleaf.sh`
2. 将压缩包上传至 Overleaf 新建项目，将项目编译器设为 `XeLaTeX`，打开目标模板目录下的 `main.tex` 即可编译。

## 课程教学大纲常用配置

在 [`教学文档/课程教学大纲/main.tex`](教学文档/课程教学大纲/main.tex) 中可按需切换版式模式：

| 命令 | 说明 |
| :--- | :--- |
| `\SyllabusFinalMode` / `\SyllabusTemplateMode` | 切换成品模式（默认隐藏填写提示）与空白模板模式（显示各栏填写说明） |
| `\EnableZhSectionPrefix` / `\DisableZhSectionPrefix` | 控制一级节标题是否输出“一、二、……”中文序号前缀 |
| `\SetCourseType{...}` | 在“课程性质”下附加“课程类型”行，适用于同一课号面向多专业且修读属性不同的课程 |
| `\DisableScheduleIdeologyColumn` | 在五列进度表模式下隐藏“课程思政融入点”列，转为四列进度表 |
| `\SetScheduleHourLabel{日学时}{Day Hour}` | 自定义教学进度表的学时列表头，适配短学期或集中实践课程 |
| `\RenderGradingVertical` / `\RenderGrading` | 切换纵向五列考核方式表（默认）与横向三/五/七列考核方式表 |

常用内容文件分工示例（`contents/00_课程信息.tex`）：

```tex
\SetCourseCode{XX00001}
\SetCourseName{工程系统建模与仿真导论}
\SetUnit{示例学院}
\SetDraft{郭小侠}
\SetReview{郭大侠}
\SetApproval{}
\SetDraftDate{2026}{9}{1}
```

- **字库路径覆盖**：仓库默认由 [`template/sztu-fonts.sty`](template/sztu-fonts.sty) 直接加载 [`template/fonts/`](template/fonts/) 内置开源字库。如需优先使用本机自备的 `simsun.ttc`、`simkai.ttf`、`simhei.ttf`、`simfang.ttf`、`times*.ttf` 等字库文件，可将其放入 `template/fonts/`，或在 `\usepackage{sztu-syllabus}` 之前定义 `\def\sztuFontPathOverride{fonts/}`。
- **独立目录拷贝使用**：可将 `教学文档/课程教学大纲/` 复制到独立课程目录，并将 `template/sztu-syllabus.sty`、`template/sztu-fonts.sty` 及 `template/fonts/` 一并置于同级目录（子目录名为 `fonts/`），无需改动 `main.tex` 即可独立编译。

## 问题反馈

本仓库**仅接受 [Issue](https://github.com/SZTU-ACM/SZTU-TeachDoc-LaTeX/issues)，不接受 Pull Request**。

如遇到版式偏差、编译问题，或学校发布新版文档参考格式与新类别文档需求，请提交 [Issue](https://github.com/SZTU-ACM/SZTU-TeachDoc-LaTeX/issues) 并附上对应官方模板或复现信息。

## 开源许可与版权说明

- **模板源码许可**：本仓库样式宏包（`template/*.sty`、`template/*.cls`）、示例 `.tex` 源文件及构建脚本基于 [MIT License](LICENSE) 发布，使用者可自由修改并用于教学与教务文档排版，编译生成的 PDF 不受协议条款限制。
- **内置开源字库许可**：`template/fonts/` 随附的 Fandol 字体（宋体、楷体、黑体、仿宋）依 [GPLv3 + Font Exception](https://ctan.org/pkg/fandol) 协议分发；TeX Gyre Termes 字体依 [GUST Font License](https://www.gust.org.pl/projects/e-foundry/licenses) 协议分发。
- **校徽与官方参考文档**：深圳技术大学校徽图形（`template/assets/sztu.png`）与官方参考文档（`template/official_documents/`）的知识产权归深圳技术大学所有，仅限本校师生在教学与教务相关活动中使用，不纳入 MIT 许可协议再授权范围。
