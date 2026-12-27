# quarto-brand-tealium <picture><source media="(prefers-color-scheme: dark)" srcset="_extensions/tealium/assets/tealium-dark.svg"><img src="_extensions/tealium/assets/tealium.svg" alt="Tealium" height="36" align="right"></picture>

[![deploy](https://github.com/royfrancis/quarto-brand-tealium/actions/workflows/main.yml/badge.svg)](https://github.com/royfrancis/quarto-brand-tealium/actions/workflows/main.yml)

A Quarto extension to add shared colors, fonts and light and dark mode to Quarto projects

![](preview.webp)

## Features

- Soft teal colors with dark slate text
- Albert Sans for text and headings, Fira Mono for code
- Square corners, light shadows and a dotted page
- Binary digits on title banners and presentation covers
- Tealium logo for websites, presentations and Typst PDFs
- Favicon for websites
- Light and dark mode
- Styles for HTML documents, websites and RevealJS presentations
- Shortcodes for the current year, date and time

## Install

- Requires Quarto >= 1.8.0
- In the root of the Quarto project (a `_quarto.yml` file is required), run in the terminal:

```bash
quarto add royfrancis/quarto-brand-tealium
```

## Usage

Quarto applies the brand automatically. Remove any local `_brand.yml` from the project.

To turn the brand off for a single page, add this to the page:

```yaml
brand: false
```

The Tealium logo is added to presentations, Typst PDFs and the sidebar of websites without a navbar. A navbar shows the favicon unless the website sets the wide logo, as described below. To leave the logo out:

- Website: add `logo: false` under the existing `navbar` or `sidebar` in `_quarto.yml`
- Presentation: add `logo: false` under `revealjs` in the document
- Typst PDF: set `brand: false` in the document, which leaves out the whole brand

The favicon of the brand is added to websites. Quarto also shows it in the navbar, as the small logo of the brand. To show the wide logo there instead, add this to `_quarto.yml`:

```yaml
website:
  navbar:
    logo:
      light: tealium
      dark: tealium-dark
```

To use another favicon, set `favicon` under `website`.

To update the extension to the latest version, run:

```bash
quarto update royfrancis/quarto-brand-tealium
```

The brand carries the look of the [tealium](https://github.com/royfrancis/tealium) course website template to any Quarto project.

For examples, see the [documentation](https://royfrancis.github.io/quarto-brand-tealium/).

## Shortcodes

| Shortcode | Output |
|---|---|
| `{{< current_year >}}` | Year, such as 2026 |
| `{{< current_date >}}` | Date as DD-MM-YYYY |
| `{{< current_time >}}` | Time as HH:MM:SS |

## Size limit on Linux

Quarto passes the brand and the settings of a page to Pandoc in one environment variable, which [Linux limits](https://man7.org/linux/man-pages/man2/execve.2.html) to 128 KB. The brand uses most of it. A page that goes over the limit renders on macOS but fails on Linux, including GitHub Actions, with this error:

```
Failed to spawn 'pandoc': Argument list too long (os error 7)
```

To avoid it, keep long CSS or scripts in a file instead of writing them in the page settings:

```yaml
format:
  html:
    include-in-header:
      file: header.html
```

## Acknowledgements

- [tealium](https://github.com/royfrancis/tealium)
- [brand.yml](https://posit-dev.github.io/brand-yml/)
- [Quarto](https://quarto.org/)

---

2027 • Roy Francis
