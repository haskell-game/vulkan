let
  nixpkgsSrc = builtins.fetchTarball {
    url =
      "https://github.com/nixos/nixpkgs/archive/0a961f2ba865a8881a7689536f72d7a37a9b0c9b.tar.gz"; # refs/heads/nixos-unstable
    sha256 = "06qm95wfpcdspg6xybpgx1fx311cwwaygki4c3a7n1v8vna42lbh";
  };

in import nixpkgsSrc { }
