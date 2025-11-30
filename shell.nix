let
  pkgs = import <nixpkgs> {};

  # Use GHC 9.6.x - stable with excellent HLS support
  haskellPackages = pkgs.haskell.packages.ghc96;

in
  pkgs.mkShell {
    buildInputs = [
      # Core Haskell toolchain
      haskellPackages.ghc
      haskellPackages.cabal-install

      # Development tools
      pkgs.haskell-language-server  # Language server (like rust-analyzer)
      haskellPackages.hlint          # Linter (like clippy)
      haskellPackages.fourmolu       # Formatter (like rustfmt)
      haskellPackages.hoogle         # Documentation search
      haskellPackages.ghcid          # Auto-reload (like cargo-watch)

      # System dependencies commonly needed by Haskell projects
      pkgs.zlib
      pkgs.pkg-config
    ];

    shellHook = ''
      echo "Haskell development environment loaded"
      echo "GHC version: $(ghc --version)"
      echo "Cabal version: $(cabal --version | head -n1)"
      echo ""
      echo "Available tools:"
      echo "  - haskell-language-server (HLS)"
      echo "  - hlint (linter)"
      echo "  - fourmolu (formatter)"
      echo "  - hoogle (docs)"
      echo "  - ghcid (auto-reload)"
      echo ""
      echo "Quick start:"
      echo "  cabal init          # Create new project"
      echo "  cabal build         # Build project"
      echo "  cabal run           # Run executable"
      echo "  cabal repl          # Start GHCi REPL"
      echo "  hoogle generate     # Build local docs database"

      # Set up local hoogle database if it doesn't exist
      if [ ! -d "$HOME/.hoogle" ]; then
        echo ""
        echo "Tip: Run 'hoogle generate' to build local documentation database"
      fi
    '';
  }
