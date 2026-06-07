# CV Template

中文 | [English](README_en.md)

一个可独立使用的 LaTeX CV 模板，适用于硕士申请、转向新领域，以及一般学术/职业场景。

## 构建

```bash
make build
```

如果启用了 `sections/publications.tex` 中可选的 BibTeX 发表列表，请使用：

```bash
make build-bib
```

Makefile 使用 Docker 镜像 `oaklight/texlive:alpine-science-cn`，因此不需要在本机安装 TeX。

## 编辑

建议从以下文件开始：

- `resume.tex` — 姓名、目标方向、联系方式链接和章节顺序
- `sections/profile.tex` — 学术简介和申请方向
- `sections/education.tex` — 学位、证书、继续教育
- `sections/coursework.tex` — 与目标项目相关的课程和准备
- `sections/academic_projects.tex` — 课程、证书、独立学习或作品集项目
- `sections/skills.tex` — 学术技能、技术技能和语言能力
- `sections/experience.tex` — 工作、实习、志愿或可迁移经历
- `sections/honors_awards.tex` — 奖学金、奖项、荣誉、证书
- `sections/service_leadership.tex` — 活动、服务、外展、领导力
- `sections/publications.tex` — 可选：论文、海报、报告、作品集或公开成果

## 推荐章节顺序

硕士申请或转向新领域的 CV，建议优先展示准备程度和匹配度：

1. 学术简介
2. 教育经历
3. 相关课程
4. 项目经历
5. 技能
6. 经历
7. 荣誉和奖项
8. 活动、服务和领导力
9. 发表和报告，如适用

如果申请更偏研究型，可以把研究项目、毕业论文和发表提前。如果申请更偏职业型，可以把实践项目、技能和相关经历提前。

## 说明

- 经历描述应以证据为主：准备、方法、贡献和结果。
- 不需要强行保留所有章节；不加分的可选章节可以删掉。
- 如果暂无发表，可以从 `resume.tex` 中移除 `sections/publications.tex`，或将该章节重命名为 `Presentations` 或 `Portfolio`。
