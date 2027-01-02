{ pkgs ? import ./nix/nixpkgs.nix, compiler ? null
, forShell ? pkgs.lib.inNixShell, hoogle ? forShell }:

let
  haskellPackages =
    import ./nix/haskell-packages.nix { inherit pkgs compiler hoogle; };

  tools = with pkgs; [
    pkg-config
    asciidoctor
    python3
    doxygen
    vulkan-validation-layers
  ];

  generator-ghc-version = "9.12";

  packages = p:
    with p;
    if compiler == "ghcHEAD" then [
      (pkgs.haskell.lib.dontCheck vulkan)
      (pkgs.haskell.lib.dontCheck VulkanMemoryAllocator)
    ] else
      [ vulkan vulkan-video vulkan-utils vulkan-utils-spirv vulkan-utils-framegraph vulkan-video-utils vulkan-init-sdl2 vulkan-init-glfw VulkanMemoryAllocator vulkan-examples openxr ]
      ++ pkgs.lib.optional (pkgs.lib.versions.majorMinor p.ghc.version == generator-ghc-version) generate-new;

in if forShell then
  haskellPackages.shellFor {
    inherit packages;
    buildInputs = tools;
    withHoogle = hoogle;
  }
else
  pkgs.lib.listToAttrs (builtins.map (value: {
    inherit value;
    name = value.pname;
  }) (packages haskellPackages))
