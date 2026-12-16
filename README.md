# Resume

[![deploy](../../actions/workflows/deploy.yml/badge.svg?branch=main)](../../actions/workflows/deploy.yml)

This is my one-page resume, written in LaTeX.
You can view the latest version at <https://aragorn1025.github.io/resume/>.

Feel free to use it as a template for your own resume!

## How to Use

1. Fork this repository.
2. Set the main content file by adding a repository variable `MAIN_CONTENT_FILE` (for example, `Aragorn_Dai_Resume`) in **Settings → Secrets and variables → Actions → Variables**.
   The page opens `<MAIN_CONTENT_FILE>.pdf`.
   If it is not set, it defaults to your GitHub username.
3. Enable GitHub Actions in the **Actions** tab of your fork.
4. Enable GitHub Pages in **Settings → Pages**, and set **Source** to **GitHub Actions**.
5. Create a branch, rename `Aragorn_Dai_Resume.tex` to `<MAIN_CONTENT_FILE>.tex`, and edit it with your own information.
   The workflow fails if `<MAIN_CONTENT_FILE>.tex` does not exist.
   Note that `Aragorn_Dai_Resume.tex` is not deployed from forks.
6. Open a pull request to `main` of your fork, and merge it.
   Make sure the base repository is your fork, not this repository.

Once the workflow finishes, your resume will be available at `https://<your-username>.github.io/<repository>/`.

Forks use the Docker image built by this repository, so the workflow fails if you modify the `Dockerfile`.

## Multiple PDFs

Every TEX file in the repository root, except `Aragorn_Dai_Resume.tex` in forks, is compiled into a PDF of the same name, available at `https://<your-username>.github.io/<repository>/<name>.pdf`.
`https://<your-username>.github.io/<repository>/` still opens `<MAIN_CONTENT_FILE>.pdf`.

## Layout Options

The layout is defined in `resume.cls`, so the TEX files only hold the content.

```latex
\documentclass[
    10pt,
    margin            = {0.5in},
    section_separator = {1.6em},
    item_separator    = {0.4em},
    point_separator   = {0.15em},
]{resume}
```

| Option | Default | Description |
|---|---|---|
| `margin` | `0.5in` | Page margin |
| `section_separator` | `1.2em` | Space above each section title |
| `item_separator` | `0.4em` | Space above each entry in the education, experience, projects, and skills sections |
| `point_separator` | `0.1em` | Space between bullet points |

Other options, such as the font size `10pt`, are passed to the `article` class.

See `Aragorn_Dai_Resume.tex` for a complete example.

## License

The template, including `resume.cls`, the `Dockerfile`, and the workflow, is licensed under the [MIT License](LICENSE).
The personal information and resume content in `Aragorn_Dai_Resume.tex` are not covered by this license, so please replace them with your own.
