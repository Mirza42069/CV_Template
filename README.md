<h1 align="center">
  CV Template
</h1>

<p align="center">
  Minimal two-column CV template in LaTeX — English and Indonesian
</p>

<div align="center">
  <a href="cv_en.pdf">
    <img alt="English CV" src="https://img.shields.io/badge/english-pdf-green.svg" />
  </a>
  <a href="cv_id.pdf">
    <img alt="Indonesian CV" src="https://img.shields.io/badge/indonesian-pdf-green.svg" />
  </a>
</div>

<br />

## Preview

#### English

You can see [PDF](cv_en.pdf)

| Page. 1 |
|:---:|
| [![English CV](cv_en.png)](cv_en.pdf) |

#### Indonesian

You can see [PDF](cv_id.pdf)

| Page. 1 |
|:---:|
| [![Indonesian CV](cv_id.png)](cv_id.pdf) |


## Quick Start

* [**Edit English CV on OverLeaf.com**](https://www.overleaf.com/docs?snip_uri=https://github.com/YOUR_USERNAME/CV_Template/archive/refs/heads/main.zip)
* [**Edit Indonesian CV on OverLeaf.com**](https://www.overleaf.com/docs?snip_uri=https://github.com/YOUR_USERNAME/CV_Template/archive/refs/heads/main.zip)

**_Note:_ Replace `YOUR_USERNAME` in the links above with your GitHub username after pushing this repo. Alternatively, download the ZIP and upload it to Overleaf manually (`New Project` > `Upload Project`).**


## How to Use

#### Requirements

A full TeX distribution is assumed. [Various distributions for different operating systems (Windows, Mac, \*nix) are available](http://tex.stackexchange.com/q/55437) but TeX Live is recommended.
You can [install TeX from upstream](https://tex.stackexchange.com/q/1092) (recommended; most up-to-date) or use `sudo apt-get install texlive-full` if you really want that.

If you don't want to install the dependencies on your system, this can also be obtained via [Docker](https://docker.com).

#### Usage

At a command prompt, run

```bash
pdflatex cv_en.tex
```

Or using docker:

```bash
docker run --rm --user $(id -u):$(id -g) -i -w "/doc" -v "$PWD":/doc texlive/texlive:latest pdflatex cv_en.tex
```

In either case, this should result in the creation of `cv_en.pdf`

#### Editing Your CV

Open `cv_en.tex` (English) or `cv_id.tex` (Indonesian) and update the following:

1. **Name and title** — find `\cvname{...}` and `\cvtitle{...}` near the top of the document
2. **Contact info** — edit the `\contactline{...}` entries (location, phone, email, website, GitHub)
3. **Professional summary** — replace the paragraph text below `\cvtitle`
4. **Experience** — edit or copy `\experienceitem{Company}{Role}{Location}{Dates}` blocks and their `\begin{cvitems}` bullet lists
5. **Education** — edit `\educationitem{School}{Degree}{Year}` entries
6. **Projects** — edit `\projectitem{Name}{Type}{Link}{Year}` entries
7. **Organization** — edit `\orgitem{Name}{Role}` entries
8. **Skills** — edit `\softitem{Category}{Tools}` entries

Recompile after each change. On Overleaf, set the compiler to **pdfLaTeX** (`Menu` → `Compiler` → `pdfLaTeX`) and click **Recompile**.

> The template uses the [Inter](https://rsms.me/inter/) font when available and falls back to Helvetica automatically, so it stays compatible across environments.


## Credit

[**LaTeX**](https://www.latex-project.org) is a fantastic typesetting program that a lot of people use these days, especially the math and computer science people in academia.

[**Inter**](https://rsms.me/inter/) is a typeface carefully crafted and designed for computer screens, created by Rasmus Andersson. It features tall x-height to aid in readability of mixed-case and lower-case text.

[**Awesome-CV**](https://github.com/posquit0/Awesome-CV) is a LaTeX template for CV/Résumé by posquit0. The reference class file (`cv_template.cls`) in this repository is based on Awesome-CV.
