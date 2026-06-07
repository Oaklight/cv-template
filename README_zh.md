# CV Template

中文 | [English](README_en.md)

一个可独立使用的 LaTeX CV 模板，适用于学术和职业场景。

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

- `resume.tex` — 姓名、联系方式链接和章节顺序
- `sections/summary.tex` — 研究兴趣或学术简介
- `sections/education.tex` — 学位、课程、论文
- `sections/research_experience.tex` — 实验室、论文和研究经历
- `sections/publications.tex` — 论文、海报、报告、手稿
- `sections/academic_projects.tex` — 学术或技术项目
- `sections/teaching_experience.tex` — 教学、辅导、指导经历
- `sections/honors_awards.tex` — 奖学金、奖项、资助
- `sections/skills.tex` — 方法、技术技能、语言
- `sections/service_leadership.tex` — 服务、外展、领导力

## 推荐章节顺序

研究型 CV 建议优先展示学术证据：

1. 研究兴趣
2. 教育经历
3. 研究经历
4. 发表和报告
5. 学术项目
6. 教学和指导经历
7. 荣誉和奖项
8. 技能
9. 服务和领导力

如果是偏技术或职业导向的 CV，可以把 `academic_projects`、`skills` 或相关工作经历放到更靠前的位置。

## 说明

- 经历描述应以证据为主：研究问题、方法、贡献和结果。
- 如果暂无发表，可以将该章节重命名为 `Presentations`，或直接删除。
