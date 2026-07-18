# CUMT Internship Report Typst Template

一个面向中国矿业大学课程实习、测绘实习和实验报告的 Typst 模板。

模板包含矿大风格封面、成绩栏、学院和学期信息、自动目录、章节编号、
图表按章编号、参考文献及附录支持。正文默认不显示页眉，仅保留页码。

> 本项目为非官方模板，与中国矿业大学官方无隶属关系。使用前请根据课程要求核对封面和提交格式。

![模板预览](docs/preview.png)

## 特点

- 中国矿业大学风格封面和校名标识
- 可配置报告名称、学期、姓名、学号、班级、实习时间、学院和指导教师
- A4 页面、12 pt 中文正文、两字符首行缩进和舒展行距
- 自动目录及 `1`、`1.1` 形式的章节编号
- 图、表、公式按章节自动编号
- 页眉默认留空，可通过 `header-text` 重新启用
- 支持参考文献、附录、代码块和伪代码

## 本地使用

克隆仓库后直接编译示例：

```bash
git clone https://github.com/Konakonai/cumt-internship-report-typst.git
cd cumt-internship-report-typst
typst compile --root . examples/main.typ example.pdf
```

在自己的项目中，可以复制 `lib.typ` 和 `assets/`，然后导入：

```typst
#import "lib.typ": report

#show: report.with(
  type: "摄影测量实习报告",
  semester: "（2025～2026学年第2学期）",
  course-name: none,
  title: none,
  class-name: "专业班级",
  student-id: "01234567",
  name: "张三",
  instructor: "指导教师",
  internship-time: "2026年7月",
  department: "环境与测绘学院",
  date: "2026.07",
  school: "环境与测绘学院",
  header-text: none,
  bibliography-file: none,
  appendix: none,
)

= 项目前期准备

== 实习任务

从这里开始撰写正文。
```

## Typst Universe

仓库已包含符合 Typst Universe 结构的 `typst.toml` 和 `template/`。
如果后续版本被收录，可使用：

```typst
#import "@preview/cumt-internship-report:0.1.0": report
```

或者初始化完整示例：

```bash
typst init @preview/cumt-internship-report:0.1.0 my-report
```

## 主要参数

| 参数 | 默认值 | 说明 |
| --- | --- | --- |
| `type` | `"课程实验报告"` | 封面报告名称 |
| `semester` | `none` | 学期说明 |
| `class-name` | `"CS2410"` | 班级 |
| `student-id` | `"U2024XXXXX"` | 学号 |
| `name` | `"张三"` | 姓名 |
| `instructor` | `"李四"` | 指导教师 |
| `internship-time` | `none` | 实习时间 |
| `department` | `none` | 开课院系及封面学院名称 |
| `date` | 当前日期 | 封面日期 |
| `header-text` | `none` | 页眉文字；保持 `none` 即不显示页眉 |
| `bibliography-file` | `none` | Typst 参考文献内容 |
| `appendix` | `none` | 附录内容 |

如需替换校名标识，可以向 `logo` 传入自定义 Typst 内容；也可以调用
`cumt-cover-header` 自定义学院、校名图片和成绩栏文字。

## 字体

模板使用跨平台字体栈。推荐安装 Noto CJK、思源宋体/黑体、TeX Gyre、
霞鹜文楷和 JetBrains Mono。系统缺少某个候选字体时，Typst 会继续尝试后续字体。

## 来源与许可

正文排版与报告工具派生自
[`simple-hust-report 0.1.1`](https://github.com/kkkkkkeng/hust-report-template-typst)，
封面、字段和默认无页眉布局针对中国矿业大学实习报告进行了调整。

项目采用 [MIT License](LICENSE)。上游署名见 [NOTICE.md](NOTICE.md)。
