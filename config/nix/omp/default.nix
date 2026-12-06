{ inputs, lib, options, ... }:
let
  settingsKeys = lib.concatMap (
    { value, ... }: if builtins.isAttrs value then builtins.attrNames value else [ ]
  ) options.programs.omp.settings.definitionsWithLocations;
in
{
  imports = [
    inputs.omp.homeManagerModules.default
    ./models.nix
    ./security.nix
    ./appearance.nix
    ./lsp.nix
    ./tasks.nix
    ./memory.nix
    ./context.nix
    ./skills.nix
  ];

  assertions = [
    {
      assertion = builtins.length settingsKeys == builtins.length (lib.unique settingsKeys);
      message = "Each top-level OMP settings key must be defined by exactly one module.";
    }
  ];

  programs.omp = {
    # Let Home Manager install OMP and generate its runtime config.
    enable = true;

    settings = {
      # Start fresh unless a previous session is explicitly selected.
      autoResume = false;

      # --------------------------------------------------
      # Updates
      #
      # OMP updates are managed through the Nix flake.
      # --------------------------------------------------

      # Skip startup update checks; the flake lock determines the installed version.
      startup.checkUpdate = false;
      # Keep OMP from self-updating outside the Nix upgrade process.
      update.auto = false;
    };
  };
}
