# Introduction to Forensic Speech Science

Slides for Introduction to Forensic Speech Science by Dr Massimiliano Canzi. The sessions follow the chapters of Leemann, A., Perkins, R., Sullivan Buker, G., & Foulkes, P. (2024), *An Introduction to Forensic Phonetics and Forensic Linguistics*, Routledge: chapters 1 to 7 (forensic phonetics and LAAP), chapters 10 to 12 (language in the legal process and authorship analysis) and chapter 13 (expert witnesses). Sessions 8 and 9 are built from the original studies those chapters cover. The figures use simulated data, except for published results that are labelled as such (for example McGehee, 1937, in session 5).

The course works on its own or with a group. For the two Praat practicals, you record yourself (session 1); session 12 also needs recordings of a few other speakers, either the other members of a group or volunteers who agree to be recorded.

| | Session | Chapter |
|---|---|---|
| 1 | Course introduction | 1 |
| 2 | Phonetic analysis | 2 |
| 3 | Speaker profiling | 3 |
| 4 | Speaker comparison | 4 |
| 5 | Earwitness evidence | 5 |
| 6 | Authentication, enhancement and speech content | 6 |
| 7 | Linguistic analysis in the asylum procedure | 7 |
| 8 | Language in the legal process | 10 |
| 9 | Authorship analysis | 11, 12 |
| 10 | Expert witnesses | 13 |
| 11 | Praat practical 1: measuring your own voice | 2, 4 |
| 12 | Praat practical 2: casework | 3–5 |

The slides are online at [mcanzi.de/fss](https://mcanzi.de/fss/01_course_introduction.html). `docs/index.html` is the course page at [mcanzi.de/fss](https://mcanzi.de/fss/), which mcanzi/mcanzi.github.io builds.

A dachshund sleeps on the QR codes and visits one other slide per session. Reading mode and handouts leave it out.

## Rendering the slides

The sessions are [Quarto](https://quarto.org) revealjs decks (`source/*.qmd`). Run `quarto render` in `source` to render every session into `docs`, which GitHub Pages serves; `quarto render 04_speaker_comparison.qmd`, or the Render button in RStudio, renders a single one. The options all sessions share (slide size, transitions, chunk defaults) are in `source/theme.yml`, which comes from mcanzi/theme and which `source/_quarto.yml` loads; each session's YAML has only its title, subtitle and footer. The decks use the shared theme from [mcanzi/theme](https://github.com/mcanzi/theme). The lightbulb or `T` switches between dark and light mode. The decks work offline. Headings are in Charis, text in Fira Sans and code in Fira Mono, which cover the IPA. Every plot is animated: in a chunk with `results: asis`, `animate_plot()` from `source/theme.R`, which also sets the plot colours, draws a ggplot whose layers, marked with `enter()` or `enter_by()`, appear one after another or on a click. `source/slides_setup.R` has the animated bars that several sessions share: `grow_bars()` and `dodged_bars()`. The fonts are in `source/fonts` (declared in `source/fonts.css`) and are embedded in each HTML file.

Requires [Quarto](https://quarto.org) (bundled with RStudio), `simling` (`remotes::install_github("mcanzi/simling")`) and `tidyverse`; `svglite`, `xml2` and `jsonlite` (animated plots); optional: `qrcode` (QR codes), `ragg` and `systemfonts` (Fira Sans in the figures).

## Licence

Course materials © Massimiliano Canzi, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) (see `LICENSE.md`). Code is licensed under the MIT License (see `LICENSE-CODE.md`). The fonts used in the slide theme (Charis, with fewer characters and renamed Theme Serif, Fira Sans, Fira Mono, Reenie Beanie) are licensed under the SIL Open Font License 1.1 (see `source/fonts/OFL-*.txt`). The contour lines behind the slides are drawn from the Terrain Tiles on AWS: SRTM data courtesy of the U.S. Geological Survey, and produced using Copernicus data and information funded by the European Union - EU-DEM layers.
