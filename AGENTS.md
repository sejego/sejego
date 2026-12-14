# Working on sejego.engineer

This repository is a personal Jekyll site that is hosted on GitHub Pages. Treat portfolio and biography text as public, factual claims about a real person; preserve the author's meaning and verify new claims with the owner.

Prioritize preserving the current design and making focused changes. Improve the design or content when it helps the requested task, while keeping the site's overall character consistent.

## Repository map

- `_config.yml` defines the site metadata, Jekyll collections, permalinks, Sass settings, and plugins. `_config_docker.yml` overrides the URL for local serving.
- `index.md` is the About page. `_pages/projects.md` renders `/portfolio/`, including the selected project gallery and publication list.
- `_projects/*.md` contains the professional project pages shown in the portfolio gallery. `_personal/*.md` contains other project pages. Collection files use YAML front matter and the `project` layout.
- `_layouts/` and `_includes/` hold shared HTML and Liquid templates. `assets/css/main.scss` imports the Sass partials in `assets/css/_sass/`; edit the relevant partial for styling changes.
- `assets/images/` holds page and project images. `_site/` is generated output and is ignored by Git.

## Project page structure

Use `_projects/2_l4ms.md` as the model for new or substantially revised professional project pages. Start with `layout: project` and the portfolio `image`, `title`, and `description` in front matter. Then use these sections in order, including only details the owner has supplied or confirmed:

1. `## Product` — explain the product or project, its purpose, and the specific part the author worked on. Place a relevant, credited image here when available.
2. `## My role` — state the author's role and organization.
3. `## What I worked on` — describe the author's concrete contributions in the first person.
4. `## Tools and technologies` — list the tools, platforms, and hardware used.
5. `## Outcome` — describe the result, link to the deliverable or evidence, and place relevant demonstration videos here.

## Editing conventions

- Check `git status` before editing. Preserve unrelated work already present in the working tree.
- Keep page URLs and existing front matter stable unless a task calls for changing them. Project filenames determine their collection permalinks and the order currently shown by the portfolio loop.
- Keep portfolio tiles and their destination pages consistent: title, description, image, and project URL should match the project content. Use site-relative paths for local images and Liquid's `relative_url` where appropriate.
- For an image with text beneath it, follow `_projects/2_l4ms.md`: use Markdown image syntax with descriptive alt text and a short image title; wrap the image and caption in Kramdown's `{:refdef: style="text-align: center;"}` and `{: refdef}` lines; put `<br>` after the image and a concise caption with a linked `Image source:` credit inside `<small>` below it.
- Follow the existing simple, responsive design. Review changes at narrow and wide widths, in light and dark color schemes, and with reduced motion where animation is involved.
- Use a concise, professional voice. Write specific copy in the first person for experience and project details. Do not invent employers, dates, metrics, publication details, or outcomes. Check that external links still lead to the intended source when editing them.
- Avoid editing generated files in `_site/`, vendored assets, or unrelated content to make a focused change.

## Local development and verification

- The Dockerfile runs `bundle exec jekyll serve --verbose --host 0.0.0.0 --port 4000 --config _config.yml,_config_docker.yml`. The local portfolio URL is `http://localhost:4000/portfolio/` when the server is running.
- Run a Jekyll build before committing changes. With Ruby and Bundler installed, use `bundle install` if needed, then `bundle exec jekyll build`. For local serving, use `bundle exec jekyll serve --config _config.yml,_config_docker.yml`.
- After content or style edits, inspect the rendered page and relevant project links. Check `git diff --check` for whitespace errors and review the diff before finishing.
- There is no dedicated automated test suite in this repository. Report which build and page checks actually ran; do not claim a successful build when the tooling is unavailable.

## Deployment

The repository uses the `github-pages` gem and a custom domain. Keep changes compatible with GitHub Pages' supported Jekyll plugins and build environment. Publishing is handled through the repository's GitHub Pages setup; do not change hosting or DNS configuration as part of ordinary content work.
