## Generating sources

- Regenerate source for `vulkan` and `VulkanMemoryAllocator`
  - Clean submodules and regenerate documentation first to ensure it's up to
    date.
  - `./scripts/regenerate.sh` will do this for you
- If there are any changes commit those before proceeding

## Versions

- Bump versions
  - Bump version on `vulkan` in `package.yaml`
  - Bump version on `vulkan-video`
  - Bump version on `VulkanMemoryAllocator`
  - Bump version on `utils`
  - Bump version on `utils-framegraph`
  - Bump version on `video-utils`
  - Bump version on `openxr`
- Bump dependency versions
  - Bump version bounds of `vulkan` dependency in `vulkan-video`
  - Bump version bounds of `vulkan` dependency in `VulkanMemoryAllocator`
  - Bump version bounds of `vulkan` dependency in `utils`
  - Bump version bounds of `vulkan` and `vulkan-utils` dependencies in `utils-framegraph`
  - Bump version bounds of all dependencies from this repository in `video-utils`
  - Bump version bounds of `vulkan` dependency in `openxr`
- Run hpack in
  - `.`
  - `./video`
  - `./VulkanMemoryAllocator`
  - `./utils`
  - `./utils-framegraph`
  - `./video-utils`
  - `./openxr`

- Make sure changelogs are up to date
  - `./changelog.md`
  - `./video/changelog.md`
  - `./VulkanMemoryAllocator/changelog.md`
  - `./utils/changelog.md`
  - `./utils-framegraph/changelog.md`
  - `./video-utils/changelog.md`
  - `./openxr/changelog.md`

## vulkan

- Build documentation (So doc building for VMA works correctly)
  - `cabal haddock --haddock-option="--hyperlinked-source"`
- Build documentation for Hackage
  - `cabal haddock  --haddock-for-hackage --haddock-option="--hyperlinked-source"`
- sdist
- unpack sdist elsewhere
- build triangle-sdl2
  - Observe it running

## VulkanMemoryAllocator

- Build documentation
  - `cabal haddock  --haddock-for-hackage --haddock-option="--hyperlinked-source" VulkanMemoryAllocator`
- sdist
- unpack sdist elsewhere
- build

## gh-pages documentation

(on my machine)

```bash
rm -rf ../vulkan-docs/*
cp -r $(nix-build --no-link nix/release.nix -A docs-combined)/* ../vulkan-docs
cd ../vulkan-docs
git add .
git commit -m 'vXXX'
git push
```

## Upload to Hackage

Upload `vulkan` first, and then the packages that depend on it. `vulkan-video-utils`
goes last, after `vulkan-video`, `VulkanMemoryAllocator`, `vulkan-utils` and
`vulkan-utils-framegraph`.

```bash
package=vulkan
cabal upload --publish "$(nix-build --no-out-link nix/release.nix -A "$package")"/*.tar.gz
cabal upload --publish --doc "$(nix-build --no-out-link nix/release.nix -A "docs.$package")"/*.tar.gz
```
