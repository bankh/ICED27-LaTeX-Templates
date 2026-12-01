# ICED27 LaTeX Template (Unofficial)

[![Open in Overleaf](<https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=for-the-badge&logo=overleaf&logoColor=white>)](https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fcodeload.github.com%2Fbankh%2FICED27-LaTeX-Templates%2Fzip%2Frefs%2Fheads%2Fmain&engine=xelatex&main_document=main.tex)
[![View on Overleaf](<https://img.shields.io/badge/View%20on-Overleaf-138A07?style=for-the-badge&logo=overleaf&logoColor=white>)](https://www.overleaf.com/project/6b0e43e575dd82c20f644ddb/share#26a4bbfe764e86936c23519527bda2ff50fb9a913d92c62e)

- **Open in Overleaf** copies this template into a new project in your own Overleaf account, ready to edit. It compiles with XeLaTeX and shows the PDF preview right away.
- **View on Overleaf** opens the shared project read-only, so you can browse the source and the compiled PDF without making a copy.

Overleaf does not provide Trebuchet MS, so headings fall back to PT Sans there.

<p align="center">
  <img src="preview/page-1.png" width="45%" alt="Page 1: first-page header, title, metadata placeholder and headings">
   
  <img src="preview/page-2.png" width="45%" alt="Page 2: lists, table, figure, equation, quote and APA references">
</p>

LaTeX version of the official ICED27 Word template for the 26th International Conference on Engineering Design (ICED27, Hamburg 2027), *Proceedings of the Design Society, Volume 7*.

Page geometry, fonts, colours and paragraph spacing come from the styles in `ICED27_Word_Template.docx`. Where the overview table in the Instructions for Authors gives different values, this template follows the Word styles.

> **Remark:** According to the Instructions for Authors, the first submission (before review) is uploaded as a **PDF only**, so this template covers it. The **camera-ready** paper must be uploaded as **both PDF and DOCX** in the official Word template. Plan for a Word conversion at that stage.

## Files

| File                           | Purpose                                                                                 |
| ------------------------------ | --------------------------------------------------------------------------------------- |
| `iced27.cls`                 | Document class: layout, headings, lists, captions, tables, equations, APA references    |
| `main.tex`                   | Example paper that shows every element covered in the Instructions for Authors          |
| `references.bib`             | APA 7 example entries from the instructions                                             |
| `iced27-logo.pdf` / `.png` | First-page header logo, taken from the Word template                                    |
| `latexmkrc`                  | Builds with XeLaTeX and biber. On WSL it also loads the fonts from `C:\Windows\Fonts` |
| `main.pdf`                   | Compiled example                                                                        |
| `preview/`                   | Page images shown in this ReadMe                                                        |

## Build

```bash
latexmk            # XeLaTeX + biber -> main.pdf
latexmk -c         # remove auxiliary files
```

- **XeLaTeX or LuaLaTeX (recommended):** uses Times New Roman and Trebuchet MS when they are installed. If they are missing, it falls back to TeX Gyre Termes and PT Sans.
- **pdfLaTeX:** uses newtx (a Times clone) for the body text and PT Sans in place of Trebuchet MS.
- **Overleaf:** use the *Open in Overleaf* badge at the top, which sets XeLaTeX for you. To set it up by hand, upload the files and choose *Menu → Compiler → XeLaTeX*. Trebuchet MS is not available there, so headings fall back to PT Sans.

## What the Class Implements

| Element              | Format                                                                                     |
| -------------------- | ------------------------------------------------------------------------------------------ |
| Page                 | A4, 25 mm margins (160 × 247 mm text area), no page numbers, no custom headers or footers |
| Body text            | Times New Roman 11 pt, justified, single line spacing, no paragraph spacing                |
| Title                | Trebuchet MS bold 18 pt, #305C89, 80 pt before and 24 pt after, sentence case              |
| Metadata placeholder | 8.5 cm box below the title, filled by the organisers (do not edit)                         |
| Headings             | Trebuchet MS: H1 bold 14 pt, H2 bold 12 pt, H3 italic 11 pt; numbered 1. / 1.1. / 1.1.1.   |
| Unnumbered heading   | `\section*{...}`, styled like H2 (Acknowledgement, References, Appendix)                 |
| Lists                | Bulleted, numbered and lettered; label at 0.63 cm, text at 1.27 cm                         |
| Figures and tables   | Centred; captions in Trebuchet MS 10 pt; figure captions below, table captions above       |
| Tables               | Times 10 pt, horizontal 0.5 pt rules only, bold header row                                 |
| Equations            | Left aligned at 1.27 cm, number at the right margin, 10 pt                                 |
| Quotes               | Italic, indented 1.27 cm on both sides                                                     |
| References           | APA 7 (biblatex-apa), Times 10 pt, 0.63 cm hanging indent                                  |

## Usage

- `\title{...}` and `\maketitle` print the first-page header, the title and the metadata placeholder box. The paper must not contain authors, affiliations, an abstract or keywords. These go into ConfTool.
- Headings: `\section`, `\subsection` and `\subsubsection` are numbered. A fourth heading level is not allowed and raises an error. Use `\appendixsection{A}` for appendices.
- Lists: `itemize`, `enumerate` and `letteredlist` (labelled a), b), …).
- Figures and tables are centred automatically, so you don't need `\centering`. Captions must not end in a full stop.
- Citations follow APA 7. Use `\parencite{key}` for (Smith, 2022) and `\textcite{key}` for Smith (2022). `\printbibliography` prints the reference list. Put braces around proper nouns in titles, for example `{{ICED}}`, because biblatex-apa converts titles to sentence case.
- The paper is limited to 10 pages, including acknowledgements, references and appendices.

### Class Options

| Option           | Effect                                                                                                          |
| ---------------- | --------------------------------------------------------------------------------------------------------------- |
| `boldcaptions` | Makes the whole caption bold. By default only the "Figure 1." label is bold, which is how the Word file renders |
| `noheader`     | Removes the first-page "Proceedings of the Design Society" header and logo                                      |
| `nobiblatex`   | Leaves bibliography setup to you                                                                                |

## Disclaimer

This template is **NOT** an official Design Society template. The ICED27 logo and the header text belong to the conference organisers. Always check your PDF against the current official Word template and the Instructions for Authors before you submit.
