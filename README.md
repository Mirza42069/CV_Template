<h1 align="center">
  CV Template
</h1>

<p align="center">
  Minimal two-column CV template in LaTeX — English and Indonesian
</p>

<div align="center">
  <a href="https://github.com/Mirza42069/CV_Template/actions/workflows/compile-pdfs.yml">
    <img alt="Compile PDFs" src="https://github.com/Mirza42069/CV_Template/actions/workflows/compile-pdfs.yml/badge.svg?branch=main" />
  </a>
  <a href="examples/cv_en.pdf">
    <img alt="English CV" src="https://img.shields.io/badge/english-pdf-green.svg" />
  </a>
  <a href="examples/cv_id.pdf">
    <img alt="Indonesian CV" src="https://img.shields.io/badge/indonesian-pdf-green.svg" />
  </a>
</div>

<br />

## Quick Start

1. Download this project as a ZIP file (or use the [Overleaf ZIP](CV_Template_Overleaf.zip))
2. Go to [Overleaf.com](https://www.overleaf.com) and select `New Project` > `Upload Project`
3. Upload the ZIP file
4. Set the compiler to **pdfLaTeX** (`Menu` > `Compiler` > `pdfLaTeX`) and click **Recompile**


## Preview

#### English

You can see [PDF](examples/cv_en.pdf)

| Page 1 |
|:---:|
| [![English CV](examples/cv_en.png)](examples/cv_en.pdf) |

#### Indonesian

You can see [PDF](examples/cv_id.pdf)

| Page 1 |
|:---:|
| [![Indonesian CV](examples/cv_id.png)](examples/cv_id.pdf) |


## Sections

The template is organized into paired two-column blocks:

| Left column (65%) | Right column (35%) |
|---|---|
| **Header** — name, title, summary | Contact info |
| **Experience** | **Education** |
| **Projects** | **Software / Skills** |
| **Organization** | **Awards** |


## How to Use

#### Requirements

A full TeX distribution is assumed. [Various distributions for different operating systems (Windows, Mac, \*nix) are available](http://tex.stackexchange.com/q/55437) but TeX Live is recommended.
You can [install TeX from upstream](https://tex.stackexchange.com/q/1092) (recommended; most up-to-date) or use `sudo apt-get install texlive-full` if you really want that.

If you don't want to install the dependencies on your system, this can also be obtained via [Docker](https://docker.com).

#### Usage

At a command prompt, run

```bash
cd examples
pdflatex cv_en.tex
```

Or using docker:

```bash
docker run --rm --user $(id -u):$(id -g) -i -w "/doc" -v "$PWD/examples":/doc texlive/texlive:latest pdflatex cv_en.tex
```

Or using the Makefile from the project root:

```bash
make
```

In either case, this should result in the creation of `examples/cv_en.pdf`


## Editing Your CV

Open `examples/cv_en.tex` (English) or `examples/cv_id.tex` (Indonesian). Each section is clearly marked with comment banners. Look for the `% --` markers and edit the data below them.

| What to change | Command | Arguments |
|---|---|---|
| Name and title | `\cvname{...}` / `\cvtitle{...}` | Your name / your headline |
| Contact info | `\contactline{...}` | Location, phone, email, website, GitHub |
| Professional summary | Plain paragraph | Free-form text below the header |
| Experience | `\experienceitem{Company}{Role}{Location}{Dates}` | Followed by `\begin{cvitems}` bullets |
| Education | `\educationitem{School}{Degree}{Year}` | |
| Projects | `\projectitem{Name}{Type}{Link}{Year}` | Followed by `\begin{cvitems}` bullets |
| Organization | `\orgitem{Name}{Role}{Location}{Dates}` | Followed by `\begin{cvitems}` bullets |
| Awards | `\awarditem{Title}{Issuer}{Year}` | |
| Skills | `\softitem{Category}{tool1, tool2, ...}` | |

To add more entries, copy an existing block and edit the values. Each section has an `% Add more:` comment showing the pattern.

Recompile after each change. On Overleaf, set the compiler to **pdfLaTeX** and click **Recompile**.

> The template uses the [Inter](https://rsms.me/inter/) font when available and falls back to Helvetica automatically, so it stays compatible across environments.


## File Structure

```
examples/
  cv_en.tex             English CV template (edit this)
  cv_id.tex             Indonesian CV template (edit this)
  cv_en.pdf             Compiled English PDF
  cv_id.pdf             Compiled Indonesian PDF
  cv_en.png             Preview screenshot (English)
  cv_id.png             Preview screenshot (Indonesian)
cv_template.cls         Reference class file (not used by templates)
.github/workflows/compile-pdfs.yml   GitHub Actions CI for PDF compilation
CV_Template_Overleaf.zip    Ready-to-upload ZIP for Overleaf
Makefile                Build script (make all)
```


## Credit

[**LaTeX**](https://www.latex-project.org) is a fantastic typesetting program that a lot of people use these days, especially the math and computer science people in academia.

[**Inter**](https://rsms.me/inter/) is a typeface carefully crafted and designed for computer screens, created by Rasmus Andersson. It features tall x-height to aid in readability of mixed-case and lower-case text.

[**Awesome-CV**](https://github.com/posquit0/Awesome-CV) is a LaTeX template for CV/Resume by posquit0. The reference class file (`cv_template.cls`) in this repository is based on Awesome-CV.
