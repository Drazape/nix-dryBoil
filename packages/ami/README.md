# Ami
[Ami](https://github.com/zigamacele/ami "Upstream GitHub repository") is an AniList desktop client built with Next.js and Tauri.

> [!TIP]
> To install the package `ami`, see [Installation Instructions](../../README.md#Installation-Instructions "Installation instructions in the root Readme")

## Implementation Notes
Upstream targets Tauri v1. Tauri v1 links against WebKitGTK 4.0, which nixpkgs has
removed in favour of WebKitGTK 4.1 (libsoup 3). The package therefore ports the
Rust shell to Tauri v2. The Next.js UI is left as upstream provides it.

The application source comes from the `ami` flake input. Its npm and Cargo
dependency graphs are pinned with `fetchNpmDeps` and `fetchCargoVendor`.

Upstream names the home page `src/pages/Home.tsx` while every link targets
`/home`. That only resolves on case-insensitive filesystems, so the page is
renamed to `home.tsx` to make navigation work on Linux.

Upstream's OAuth flow invokes a `plugin:oauth|start` command that the Rust
project never registers, and it relies on an unset `NEXT_PUBLIC_CLIENT_ID`. The
package does not repair that flow and adds no login interface. Instead, Ami
reads the AniList access token directly from dconf.

Store the token once, for example:

```sh
dconf write /com/zigamacele/ami/access-token "'<token>'"
```

The token is read through the `com.zigamacele.ami` GSettings schema at startup
and used for every GraphQL request. The Logout button clears it again. No client
ID is required by the application.

The schema is installed under `$out/share/gsettings-schemas/ami-0.1.0` and
`wrapGAppsHook3` adds that directory to `XDG_DATA_DIRS`, so the wrapped binary
finds the schema automatically.

A token can be obtained by creating an AniList application at
<https://anilist.co/settings/developer> with the redirect URL
`https://anilist.co/api/v2/oauth/pin`, authorizing it, and copying the token
AniList displays.
