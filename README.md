# Kunal Pahwa: resume

One source file, built into every format a job application asks for.

## Edit and build

1. Edit `resume.toml`. It is plain text: no LaTeX, and ASCII only. Wrap a number in
   `**double asterisks**` to bold it; keep that to a handful of headline results.
2. Run `make`. If your default `python3` lacks `python-docx`, point it at one that has it:
   `make PYTHON=~/.pyenv/versions/3.12.1/bin/python3`.

`make` writes these files and then checks them:

| File | Use |
|---|---|
| `dist/a4/Kunal_Pahwa_Resume.pdf` and `.docx` | India, Europe, UK, Middle East, APAC |
| `dist/us-letter/Kunal_Pahwa_Resume.pdf` and `.docx` | United States |
| `dist/Kunal_Pahwa_Resume.txt` | Application forms that ask you to paste a resume |
| `cv.tex` | Generated. The GitHub workflow compiles it into the published `cv.pdf` |

Upload the PDF by default. If a portal's auto-fill gets fields wrong, upload the DOCX instead.

Needs Python 3.11+, `python-docx`, `pdflatex`, and Poppler (`pdftotext`, `pdfinfo`, `pdffonts`).
LibreOffice is optional; with it, the check also counts the pages of the Word files.

## What the check proves

`make check` reads each built file back the way a resume parser would and fails if:

- the PDF text differs from the plain-text master in any of three extraction modes
  (layout analysis, content-stream order, fixed layout)
- the Word text differs from the plain-text master, or the file has a table or header/footer text
- email, phone or profile link is not readable as plain text
- section headings are missing or out of order, or a job's dates are not next to its title
- any character is outside ASCII, a font lacks a Unicode map, or a file runs past two pages

## Keyword coverage

`keywords.txt` lists terms that engineering-lead and AI-engineering job ads commonly screen for.
`make match` shows which of them your experience bullets mention, which appear only in the
skills list, and which are missing. To tailor for one application, save the job ad as `job.txt`
and run `make match JOB=job.txt`: it scores you against only the terms that ad uses.
Add a term to `keywords.txt` when a job ad uses one the list lacks.

A term in a bullet beats the same term in the skills list: parsers count both, but recruiters
look for evidence. Only add a term you can back up in an interview.

## Layout rules

The layout is deliberately plain, because each of these breaks some parser:
tables, columns, right-aligned dates, icons, text boxes, page headers and footers,
ligatures, and words hyphenated across lines.

## Credits

The publishing workflow is adapted from [autoCV](https://github.com/jitinnair1/autoCV)
by Jitin Nair (MIT License).
