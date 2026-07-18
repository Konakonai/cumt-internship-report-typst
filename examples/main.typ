#import "../lib.typ": report

#show: report.with(
  type: "实习报告",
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

本模板保留中国矿业大学风格封面，正文采用清晰的中文报告排版。正文为十二磅衬线字体，首行缩进两个汉字，使用较为舒展的行距。

#figure(
  caption: [示例数据表],
  table(
    columns: (1fr, 2fr),
    inset: 7pt,
    align: (center, left),
    [*项目*], [*内容*],
    [资料检查], [核对文件数量、坐标系统和完整性],
    [成果整理], [统一命名并完成质量检查],
  ),
)

= 数据处理与成果

== 处理流程

根据任务要求完成资料检查、数据处理、成果生成和质量评价。图、表、公式均按照章节自动编号。

#figure(
  caption: [示例成果图],
  rect(width: 75%, height: 5cm, fill: luma(235), stroke: 0.6pt)[
    #align(center + horizon)[在此插入成果图片]
  ],
)

= 总结

通过本次实习，掌握了相关数据处理流程，并能够结合质量指标对成果进行检查与分析。
