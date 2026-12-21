# Computational Phage Biodiscovery Group (KU-CBD)

Public research website of the Computational Phage Biodiscovery Group, Section for Hologenomics, Globe Institute, University of Copenhagen, led by Professor Thomas Sicheritz-Pontén.

- **Public site:** https://phagediscovery.org/ (also reachable via `www.phagediscovery.org`, `phagediscovery.dk`, and `www.phagediscovery.dk`)
- **Official KU group page:** https://globe.ku.dk/research/hologenomics/sicheritz-group/

## Stack

Built with native Jekyll and GitHub Pages (Markdown, YAML data, Liquid templates, HTML, and CSS), with no custom build pipelines or external backend dependencies.

## Structure

- `_projects/` — Funded grants (`kind` unset, dated for Current/Upcoming/Completed grouping) and ongoing research projects (`kind: research`).
- `_research/` — Core research themes.
- `_resources/` — Software, databases, and scientific platforms.
- `_people/` — Group members.
- `_data/` — Shared metadata (`banners.yml`, `languages.yml`, `navigation.yml`, `publications.yml`).
- `da/`, `sv/`, `de/`, `zh/` — Selected multilingual pages linked via `lang` and `translation_key`.
- `assets/css/themes/` — Interchangeable colour themes (`scientific-atlas`, `botanical-library`, `cabinet-of-curiosities`), selected via `visual_theme` in `_config.yml`.

## Local preview

Requires Ruby 3.3 and Bundler:

```sh
./preview.sh
```

Then open `http://localhost:4000/`.
