# CV Template

[中文](README_zh.md) | English

A standalone LaTeX CV template for master's applications, career transition, and general academic/professional use.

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

- `resume.tex` — name, target field, contact links, and section order
- `sections/profile.tex` — academic profile and intended direction
- `sections/education.tex` — degrees, certificates, continuing education
- `sections/coursework.tex` — program-relevant courses or preparation
- `sections/academic_projects.tex` — course, certificate, independent, or portfolio projects
- `sections/skills.tex` — academic, technical, and language skills
- `sections/experience.tex` — work, internship, volunteer, or transferable experience
- `sections/honors_awards.tex` — scholarships, awards, honors, certificates
- `sections/service_leadership.tex` — activities, service, outreach, leadership
- `sections/publications.tex` — optional papers, posters, talks, portfolios, or public-facing work

## Suggested section order

For master's applications or career-transition CVs, prioritize preparation and fit:

1. Academic profile
2. Education
3. Relevant coursework
4. Selected projects
5. Skills
6. Experience
7. Honors and awards
8. Activities, service, and leadership
9. Publications and presentations, if applicable

For a more research-oriented application, move research projects, thesis work, and publications higher. For a professional program, move practical projects, skills, and relevant experience higher.

## Notes

- Keep descriptions evidence-based: preparation, method, contribution, result.
- Do not force every section. Remove optional sections that do not strengthen the application.
- If there are no publications, remove `sections/publications.tex` from `resume.tex` or rename the section to `Presentations` or `Portfolio`.
