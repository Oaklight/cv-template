# CV Template

[中文](README_zh.md) | English

A standalone LaTeX CV template for academic and professional use.

## Build

```bash
make build
```

If you enable the optional BibTeX publication list in `sections/publications.tex`, use:

```bash
make build-bib
```

The Makefile uses Docker image `oaklight/texlive:alpine-science-cn`, so no local TeX installation is required.

## Edit

Start with:

- `resume.tex` — name, contact links, and section order
- `sections/summary.tex` — research interests or academic profile
- `sections/education.tex` — degrees, coursework, thesis
- `sections/research_experience.tex` — lab, thesis, and research work
- `sections/publications.tex` — papers, posters, talks, manuscripts
- `sections/academic_projects.tex` — academic or technical projects
- `sections/teaching_experience.tex` — teaching, tutoring, mentoring
- `sections/honors_awards.tex` — scholarships, awards, grants
- `sections/skills.tex` — methods, technical skills, languages
- `sections/service_leadership.tex` — service, outreach, leadership

## Suggested section order

For research-oriented CVs, prioritize academic evidence:

1. Research interests
2. Education
3. Research experience
4. Publications and presentations
5. Academic projects
6. Teaching and mentoring
7. Honors and awards
8. Skills
9. Service and leadership

For a more technical or professional CV, move `academic_projects`, `skills`, or relevant work experience higher.

## Notes

- Keep descriptions evidence-based: research question, method, contribution, result.
- If there are no publications, rename the section to `Presentations` or remove it.
