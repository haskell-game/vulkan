# Haskell package overrides
{ pkgs ? import ./nixpkgs.nix, compiler ? null, hoogle ? false
, safeVulkanFFI ? false, safeOpenXrFFI ? false, buildProfiling ? false
, buildInstrumented ? false, openxrNoVulkan ? false }:

with pkgs.haskell.lib.compose;

let
  gitignore = pkgs.nix-gitignore.gitignoreSourcePure ../.gitignore;
  aggressiveFilter = root:
    builtins.filterSource (path: _type:
      let relative = pkgs.lib.removePrefix (toString root) path;
      in (pkgs.lib.any (x: baseNameOf path == x) [
        "package.yaml"
        "changelog.md"
        "readme.md"
        "LICENSE"
      ]) || pkgs.lib.any
      (dir: relative == dir || pkgs.lib.hasPrefix "${dir}/" relative) [
        "/src"
        "/src-manual"
        "/test"
        "/vk"
        "/xr"
        "/khronos-spec"
        "/vma"
      ]) root;
  mod = if buildProfiling then
    drv: doHaddock (enableLibraryProfiling drv)
  else
    drv: doHaddock (disableLibraryProfiling drv);

  baseHaskellPackages = if compiler == null then
    pkgs.haskellPackages
  else
    pkgs.haskell.packages.${compiler};

  overrides = self: super:
    {
      #
      # Our packages
      #
      vulkan = self.developPackage {
        name = "vulkan";
        root = aggressiveFilter ../.;
        overrides = _: _: { vulkan = pkgs.vulkan-loader; };
        modifier = mod;
        returnShellEnv = false;
        cabal2nixOptions = with pkgs.lib;
          concatStringsSep " "
          (optional safeVulkanFFI "--flag=safe-foreign-calls"
            ++ optional buildInstrumented "--flag=trace-calls");
      };
      vulkan-video = self.developPackage {
        name = "vulkan-video";
        root = gitignore ../video;
        modifier = mod;
        returnShellEnv = false;
        cabal2nixOptions =
          pkgs.lib.optionalString safeVulkanFFI "--flag=safe-foreign-calls";
      };
      vulkan-utils = self.developPackage {
        name = "vulkan-utils";
        root = gitignore ../utils;
        modifier = drv: addExtraLibrary pkgs.vulkan-headers (mod drv);
        returnShellEnv = false;
      };
      vulkan-utils-spirv = self.developPackage {
        name = "vulkan-utils-spirv";
        root = gitignore ../utils-spirv;
        # tests compile GLSL fixtures with the glslang quasiquoters
        modifier = drv: addBuildTools [ pkgs.glslang ] (mod drv);
        returnShellEnv = false;
      };
      vulkan-utils-framegraph = self.developPackage {
        name = "vulkan-utils-framegraph";
        root = gitignore ../utils-framegraph;
        modifier = mod;
        returnShellEnv = false;
      };
      vulkan-video-utils = self.developPackage {
        name = "vulkan-video-utils";
        root = gitignore ../video-utils;
        modifier = mod;
        returnShellEnv = false;
      };
      vulkan-init-sdl2 = self.developPackage {
        name = "vulkan-init-sdl2";
        root = gitignore ../utils-init/vulkan-init-sdl2;
        modifier = mod;
        returnShellEnv = false;
      };
      vulkan-init-glfw = self.developPackage {
        name = "vulkan-init-glfw";
        root = gitignore ../utils-init/vulkan-init-glfw;
        modifier = mod;
        returnShellEnv = false;
      };
      VulkanMemoryAllocator = self.developPackage {
        name = "VukanMemoryAllocator";
        root = gitignore ../VulkanMemoryAllocator;
        modifier = drv: addExtraLibrary pkgs.vulkan-headers (mod drv);
        returnShellEnv = false;
      };
      vulkan-examples = self.developPackage {
        name = "vulkan-examples";
        root = gitignore ../examples;
        modifier = drv:
          dontCheck
          (addExtraLibrary pkgs.renderdoc
            (addBuildTools [ pkgs.glslang pkgs.shaderc ] (mod drv)));
        returnShellEnv = false;
        cabal2nixOptions = "--flag=renderdoc";
      };
      generate-new = self.developPackage {
        name = "generate-new";
        root = aggressiveFilter ../generate-new;
        modifier = drv: dontHaddock (mod drv);
        returnShellEnv = false;
      };
      openxr = self.developPackage {
        name = "openxr";
        root = aggressiveFilter ../openxr;
        overrides = _: _: { openxr_loader = pkgs.openxr-loader; };
        modifier = mod;
        returnShellEnv = false;
        cabal2nixOptions = with pkgs.lib;
          concatStringsSep " "
          (optional openxrNoVulkan "--flag=-use-vulkan-types"
            ++ optional safeOpenXrFFI "--flag=safe-foreign-calls"
            ++ optional buildInstrumented "--flag=trace-calls");
      };

      #
      # Overrides for examples
      #
      # profiling
      hs-speedscope = markUnbroken (addBuildDepend self.machines (overrideSrc {
        src = pkgs.fetchFromGitHub {
          owner = "mpickering";
          repo = "hs-speedscope";
          rev = "191cf7d472a6644b438e2c9f7b6175ef283f41c4";
          sha256 = "0y0hzqz1jr79jzzxd7pkra7vzyiwnn79b2bbq1vd7yw9i31qla8b";
        };
      } super.hs-speedscope));
      opentelemetry-extra = markUnbroken (dontCheck super.opentelemetry-extra);

      #
      # Dependencies for vulkan-utils-spirv, absent or too old in nixpkgs
      #
      # dontCheck: hedgehog property gives up on discards
      geomancy = dontCheck (self.callHackageDirect {
        pkg = "geomancy";
        ver = "0.4.2.0";
        sha256 = "1naxpy9hzgbscxf2kyg3al1acq442s744bgpb0xlgk6cq3iaynn6";
      } { });
      gl-block = self.callHackageDirect {
        pkg = "gl-block";
        ver = "1.2";
        sha256 = "0zfh9ss6vmahwxz3sdv59hmyh98cw5dhamp6pkq5jddc1xx92wkg";
      } { };
      spirv-reflect-ffi = self.callHackageDirect {
        pkg = "spirv-reflect-ffi";
        ver = "0.4.2";
        sha256 = "0gn9r0sqmhmc40h41ml4212cpw15wwbq0npv5kzwdn3zfszac671";
      } { };

      #
      # Dependencies for the glitch-post example, absent or too old in nixpkgs
      #
      pl-synth = self.callCabal2nix "pl-synth" (pkgs.fetchFromGitLab {
        owner = "dpwiz";
        repo = "pl-synth";
        rev = "df3608625b4cd601f6081799de238b27be89bbff";
        sha256 = "sha256-OhTnvEhT/qu62asg8DnCp/kEbqpJ9pwZO4fUVFVi340=";
      }) { };
    } // pkgs.lib.optionalAttrs hoogle {
      ghc = super.ghc // { withPackages = super.ghc.withHoogle; };
      ghcWithPackages = super.ghcWithPackages.override { withHoogle = true; };
    };

in baseHaskellPackages.override { inherit overrides; }
