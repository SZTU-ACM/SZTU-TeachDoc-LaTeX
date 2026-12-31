# 课程教学大纲 LaTeX 模板

本目录提供深圳技术大学《课程教学大纲》的标准 LaTeX 模板，底层样式位于 [`../../template/sztu-syllabus.sty`](../../template/sztu-syllabus.sty)，字体由共享字库宏包 [`../../template/sztu-fonts.sty`](../../template/sztu-fonts.sty) 从 [`../../template/fonts/`](../../template/fonts/) 统一加载（不依赖系统字体）。模板支持封面、课程基本信息、阅读材料、教学内容与课内实践（含八列实验项目表）、分维度教学目标、四/五/六列教学进度表、纵向与横向考核方式表、课程目标达成度计算矩阵及毕业要求指标点支撑矩阵。

## 文件分工

| 文件 | 作用 | 是否需要编辑 |
| :--- | :--- | :---: |
| `contents/00_课程信息.tex` | 封面字段、学分学时、中英文简介、课程总目标与思政育人目标 | **需要** |
| `contents/01_封面.tex` | 渲染标准封面 | 无需修改 |
| `contents/02_课程基本信息.tex` | 渲染课程基本信息节 | 无需修改 |
| `contents/02b_教学目标.tex` | 知识、能力、素质三维度课程目标表 | **需要** |
| `contents/03_阅读材料.tex` | 推荐教材与参考书目 | **需要** |
| `contents/04_教学内容与学习目标.tex` | 课堂讲授各章内容、重难点、教学方法、学习目标与课程思政 | **需要** |
| `contents/04b_课内实践.tex` | 八列实验项目表、实验项目详述与课外实践说明 | 按需编辑 |
| `contents/05_教学进度.tex` | 教学进度表（支持 4 / 5 / 6 列模式） | **需要** |
| `contents/06_考核方式.tex` | 考核方式表与课程目标达成度计算矩阵 | **需要** |
| `contents/07_支撑关系.tex` | 毕业要求指标点及课程目标支撑矩阵（H / M / L） | **需要** |
| `main.tex` | 文档编译入口与全局模式开关 | 按需调整 |

## 常用模式开关（`main.tex`）

| 命令 | 作用 |
| :--- | :--- |
| `\SyllabusFinalMode` | 成品模式，隐藏空白模板提示文案 |
| `\SyllabusTemplateMode` | 空白模板模式，显示各栏目填写提示 |
| `\EnableZhSectionPrefix` | 节标题添加中文序号（如“一、课程基本信息(I Course Information)”） |
| `\DisableZhSectionPrefix` | 节标题不加中文序号（如“课程基本信息(I Course Information)”） |

## 核心编辑命令速查

### 1. 封面与课程基本信息（`contents/00_课程信息.tex`）

- 封面字段：`\SetCourseCode`、`\SetCourseName`、`\SetUnit`、`\SetDraft`、`\SetReview`、`\SetApproval`、`\SetDraftDate{年}{月}{日}`。
- 基本信息：`\SetCourseNameBI`、`\SetCourseNameEN`、`\SetTotalCredits`、`\SetCredits`、`\SetCreditsDetail`、`\SetCreditHours`、`\SetCreditHoursDetail`、`\SetNature`、`\SetCourseType`（可选）、`\SetStudents`、`\SetPrerequisite`。
- 中英文段落：`\SetIntroduction{中文}{英文}`、`\SetGoal{中文}{英文}`、`\SetIdeologyGoal{中文}{英文}`。

### 2. 理论章节与课内实践（`04_教学内容与学习目标.tex`、`04b_课内实践.tex`）

- 在每次 `\AddInClassChapter{章号}{中文章名}{英文章名}{教学内容}{学习目标}` 前，可按需调用 `\SetChapterFocus{…}`、`\SetChapterMethod{…}` 与 `\SetChapterIdeology{…}`，渲染后自动重置。
- 学习目标块使用 `\ObjMaster{…}`、`\ObjComprehend{…}`、`\ObjKnow{…}`；多条内容以中文分号`；`分隔，自动生成`（1）（2）……`序号，单条不编号。
- 课内实践正文提供 `\SyllabusPracticeHeading`、`\SyllabusProjectHeading`、`\SyllabusLabelHeading`、`\SyllabusItemList` 与八列页宽实验项目表环境 `SyllabusExperimentTable`。

### 3. 教学进度表（`05_教学进度.tex`）

- **六列模式（含“教学手段/方式”与“课程思政融入点”）**：直接调用 `\AddScheduleRowSix{周次}{周学时}{主要教学内容}{教学手段/方式}{实验实践教学内容}{课程思政融入点}`。
- **五列 / 四列模式**：调用 `\AddScheduleRow{周次}{周学时}{主要教学内容}{实验实践教学内容}[{课程思政融入点}]`；隐藏思政列时在前置行加入 `\DisableScheduleIdeologyColumn`。
- 短学期课程可调用 `\SetScheduleHourLabel{日学时}{Day Hour}` 更改学时列表头。

### 4. 考核方式与达成度矩阵（`06_考核方式.tex`）

- **纵向五列表（默认）**：使用 `\AddVertGradeSpan`、`\AddVertGradeCont`、`\AddVertGradeEnd`、`\AddVertGradeSingle` 与 `\SetGradeFormula`，调用 `\RenderGradingVertical` 渲染。
- **横向三 / 五 / 七列表**：使用 `\SetGradeColumns{3|5|7}`、`\SetGradeGroups{平时}{期末}` 配合 `\AddGradeRowThree` 或 `\AddGradeRowBegin` / `\GradeCol` / `\AddGradeRowEnd`，调用 `\RenderGrading` 渲染。
- **达成度矩阵**：使用 `\SetAttainmentColsFour`、`\AddAttainmentRowFour`、`\SetAttainmentFooterFour` 与 `\RenderAttainmentMatrix` 渲染。

### 5. 毕业要求支撑关系（`07_支撑关系.tex`）

- **公共选修课**：仅调用 `\AddSupportNote{中文}{英文}` 与 `\RenderGraduationSupport`。
- **专业课**：额外调用 `\AddGraduationIndicator`、`\SetSupportMatrixHead{列数}{表头列}`、`\AddSupportMatrixRow` 与 `\SetSupportLegend`，系统按指标点列数自动等分列宽。

## 编译方式

在仓库根目录执行：

```bash
# macOS / Linux / Git Bash
bash tools/build.sh 课程教学大纲

# Windows（CMD / PowerShell）
.\tools\build.bat 课程教学大纲
```

亦可在当前目录直接运行 `latexmk -xelatex main.tex` 或执行两次 `xelatex main.tex`。
