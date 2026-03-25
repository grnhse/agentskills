{
  description = "Agent Skills reference library and CLI";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = {
    self,
    nixpkgs,
    ...
  }: let
    forAllSystems = nixpkgs.lib.genAttrs [
      "aarch64-darwin"
      "aarch64-linux"
      "x86_64-darwin"
      "x86_64-linux"
    ];
  in {
    packages = forAllSystems (system: let
      pkgs = nixpkgs.legacyPackages.${system};
      skillsRef = pkgs.python3Packages.buildPythonApplication {
        pname = "skills-ref";
        version = "0.1.0";
        pyproject = true;
        src = ./skills-ref;
        build-system = [pkgs.python3Packages.hatchling];
        dependencies = [
          pkgs.python3Packages.click
          pkgs.python3Packages.strictyaml
        ];
        nativeCheckInputs = [pkgs.python3Packages.pytestCheckHook];
        meta = {
          description = "Reference library and CLI for managing and validating Agent Skills";
          homepage = "https://github.com/agentskills/agentskills/tree/main/skills-ref";
          license = pkgs.lib.licenses.asl20;
          mainProgram = "skills-ref";
        };
      };
    in {
      default = skillsRef;
      skills-ref = skillsRef;
    });
  };
}
