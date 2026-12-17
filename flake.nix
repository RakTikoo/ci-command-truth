{
  description = "Verify that every run: command in GitHub workflows actually exists: npm/make/just/task targets, script files and python -m modules";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.python3Packages.buildPythonApplication (finalAttrs: {
            pname = "ci-command-truth";
            version = "0.4.1";
            pyproject = true;

            src = pkgs.fetchPypi {
              pname = "ci_command_truth";
              inherit (finalAttrs) version;
              hash = "sha256-RDgbs2NAbwCXZhc+4iltnmjcvVabKAqPxzfy4baxTwU=";
            };

            build-system = with pkgs.python3Packages; [ setuptools ];

            pythonImportsCheck = [ "ci_command_truth" ];

            doInstallCheck = true;

            installCheckPhase = ''
              runHook preInstallCheck

              $out/bin/ci-command-truth --help > /dev/null

              runHook postInstallCheck
            '';

            meta = {
              description = "Verify that every run: command in GitHub workflows actually exists: npm/make/just/task targets, script files and python -m modules";
              homepage = "https://github.com/RakTikoo/ci-command-truth";
              license = pkgs.lib.licenses.mit;
            };
          });
        }
      );

      apps = forAllSystems (system: {
        default = {
          type = "app";
          program = "${self.packages.${system}.default}/bin/ci-command-truth";
          meta = {
            description = "Verify that every run: command in GitHub workflows actually exists: npm/make/just/task targets, script files and python -m modules";
          };
        };
      });
    };
}
