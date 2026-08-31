<a id="readme-top"></a>

<!--
*** README based on the Best-README-Template:
*** https://github.com/othneildrew/Best-README-Template
-->

[![Deploy status][pages-shield]][pages-url]
[![License: GPL v3][license-shield]][license-url]
[![Made with Jekyll][jekyll-shield]][jekyll-url]

<br />
<div align="center">
  <h3 align="center">AleixMT.github.io</h3>

  <p align="center">
    The source of Aleix Mariné-Tena's personal portfolio website.
    <br />
    <a href="https://aleixmt.github.io"><strong>Visit the site »</strong></a>
    <br />
    <br />
    <a href="https://github.com/AleixMT/AleixMT.github.io/issues">Report Bug</a>
    ·
    <a href="https://github.com/AleixMT/AleixMT.github.io/issues">Request Feature</a>
  </p>
</div>

<details>
  <summary>Table of Contents</summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
      <ul><li><a href="#built-with">Built With</a></li></ul>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#prerequisites">Prerequisites</a></li>
        <li><a href="#installation">Installation</a></li>
      </ul>
    </li>
    <li><a href="#usage">Usage</a></li>
    <li><a href="#deployment">Deployment</a></li>
    <li><a href="#roadmap">Roadmap</a></li>
    <li><a href="#contributing">Contributing</a></li>
    <li><a href="#license">License</a></li>
    <li><a href="#contact">Contact</a></li>
    <li><a href="#acknowledgments">Acknowledgments</a></li>
  </ol>
</details>

## About The Project

`AleixMT.github.io` is the [GitHub Pages](https://pages.github.com/) repository that builds and
serves [aleixmt.github.io](https://aleixmt.github.io), the personal portfolio of Aleix
Mariné-Tena.

It is a [Jekyll](https://jekyllrb.com/) site using the
[Just the Docs](https://just-the-docs.com/) theme. Every section of the portfolio — studies,
skills, jobs, projects, organizations, certificates, grants, awards, congresses, publications and
volunteering — is a page under `_posts/`, organised into nested categories by the theme's
`parent` / `grand_parent` / `nav_order` front matter. `index.md` is the landing page and
`_config.yml` holds the site-wide settings.

The project section of this site is kept in sync, one way, from the `portfolio.yml` in the
[portfolio](https://github.com/AleixMT/portfolio) repository (see that repo's `CLAUDE.md`).

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### Built With

* [Jekyll](https://jekyllrb.com/)
* [Just the Docs](https://just-the-docs.com/)
* [Ruby](https://www.ruby-lang.org/) 3.1
* [GitHub Pages](https://pages.github.com/)
* [GitHub Actions](https://docs.github.com/actions)
* [Docker](https://www.docker.com/) / Docker Compose

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Getting Started

There are two supported ways to run the site locally: with Docker (nothing to install beyond
Docker itself) or with a native Ruby toolchain.

### Prerequisites

For the Docker workflow:

* Docker
* Docker Compose v2

For the native workflow:

* Ruby 3.1.x (see [`.ruby-version`](.ruby-version); [`rbenv`](https://github.com/rbenv/rbenv) is
  recommended to manage it)
* Bundler 2.4.13

  ```sh
  gem install bundler -v 2.4.13
  ```

### Installation

1. Clone the repository

   ```sh
   git clone https://github.com/AleixMT/AleixMT.github.io.git
   cd AleixMT.github.io
   ```

2. **Docker workflow** — build and serve with live reload:

   ```sh
   docker compose up --build
   ```

   The site is served at <http://localhost:4001> (host port `4001` → container port `4000`).

3. **Native workflow** — install the gems and serve:

   ```sh
   bundle install
   bundle exec jekyll serve
   ```

   The site is served at <http://localhost:4000>. A `makefile` is also provided:
   `make run` (background), `make debug` (foreground, verbose), `make clean`.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Usage

* **Add or edit content** — create a Markdown file under `_posts/`. Use the Just the Docs front
  matter to place it in the navigation:

  ```yaml
  ---
  layout: default
  title: My Page
  permalink: /Section/My-Page
  parent: Section
  nav_order: 1
  ---
  ```

* **Projects** live under `_posts/Projects/<Academic|Job|Personal>_Projects/<name>.md` with
  `parent: <…> Projects` and `grand_parent: Projects`.
* **Landing page** — edit `index.md`.
* **Site settings** (title, theme, search, navigation behaviour) — edit `_config.yml`. Jekyll
  does **not** hot-reload `_config.yml`; restart the server after changing it.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Deployment

Every push to `master` triggers [`.github/workflows/pages.yml`](.github/workflows/pages.yml),
which builds the site with Jekyll (`JEKYLL_ENV=production`) and publishes it to GitHub Pages.
The workflow can also be run manually from the **Actions** tab.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Roadmap

- [ ] Finish populating every section (the landing page still shows an "under construction"
      notice).
- [ ] Docker image with hot reload for local authoring.
- [ ] Keep all sections — not just projects — in sync with `portfolio.yml`.
- [ ] Remove leftover scaffolding (`main.py`).

See the [open issues](https://github.com/AleixMT/AleixMT.github.io/issues) for the full list.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Contributing

Contributions are welcome.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## License

Distributed under the GNU General Public License v3.0. See [`LICENSE`](LICENSE) for more
information.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Contact

Aleix Mariné-Tena

* GitHub: [@AleixMT](https://github.com/AleixMT)
* LinkedIn: [aleixmt](https://www.linkedin.com/in/aleixmt/)
* Site: <https://aleixmt.github.io>

Project link: <https://github.com/AleixMT/AleixMT.github.io>

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Acknowledgments

* [Just the Docs](https://github.com/just-the-docs/just-the-docs)
* [Best-README-Template](https://github.com/othneildrew/Best-README-Template)
* [GitHub Pages](https://pages.github.com/)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->
[pages-shield]: https://github.com/AleixMT/AleixMT.github.io/actions/workflows/pages.yml/badge.svg
[pages-url]: https://github.com/AleixMT/AleixMT.github.io/actions/workflows/pages.yml
[license-shield]: https://img.shields.io/badge/License-GPLv3-blue.svg
[license-url]: https://www.gnu.org/licenses/gpl-3.0
[jekyll-shield]: https://img.shields.io/badge/Made%20with-Jekyll-c52d2a.svg
[jekyll-url]: https://jekyllrb.com/
