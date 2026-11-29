# Ami
[Ami](https://github.com/zigamacele/ami "Upstream GitHub repository") is an AniList desktop client built with Next.js and Tauri.

> [!TIP]
> To install the package `ami`, see [Installation Instructions](../../README.md#Installation-Instructions "Installation instructions in the root Readme")

## Implementation Notes
Upstream targets Tauri v1. Tauri v1 links against WebKitGTK 4.0, which nixpkgs has
removed in favour of WebKitGTK 4.1 (libsoup 3). The package therefore ports the
Rust shell to Tauri v2; the Next.js frontend is built unchanged.

The application source comes from the `ami` flake input. Its npm and Cargo
dependency graphs are pinned with `fetchNpmDeps` and `fetchCargoVendor`.

> [!WARNING]
> Upstream's OAuth flow invokes a `plugin:oauth|start` command that is not
> registered by the upstream Rust project. Signing in may not work.
