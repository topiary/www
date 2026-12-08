# Topiary website

These are the static assets for the Topiary website, deployed on GitHub
Pages. During the build, other assets are brought in from external
repositories:

- The latest version of the [Topiary Book][book]
- The latest release of the [Topiary playground][playground]
- The [Topiary logo][logo] and icons

The build-and-deploy can be triggered by updates to these assets, as
well as updates to the assets in this repository.

## The logo

The animated logo must be part of the page itself, rather than an
`<img>`, for its animation to render smoothly. It's several megabytes of
SVG, so `htdocs/index.html` holds a `<!-- LOGO -->` placeholder instead,
which `scripts/install-logo.sh` replaces with the logo at build time;
the script also installs the favicons.

To preview the page locally, install the logo into a copy of `htdocs`,
so that the placeholder in the original is left intact:

```sh
logo="$(nix build github:topiary/logo --no-link --print-out-paths)"
preview="$(mktemp --directory)"
cp --recursive htdocs/. "${preview}"
scripts/install-logo.sh "${logo}" "${preview}"
xdg-open "${preview}/index.html"
```

[book]: https://github.com/topiary/topiary/tree/main/docs/book
[logo]: https://github.com/topiary/logo
[playground]: https://github.com/topiary/playground
