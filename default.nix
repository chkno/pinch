{ pkgs ? import <nixpkgs> { } }:
pkgs.python3Packages.callPackage
({ lib, buildPythonPackage, nix, git, autopep8, mypy, pylint, }:
  buildPythonPackage rec {
    pname = "pinch";
    version = "1.3";
    src = lib.cleanSource ./.;
    checkInputs = [ nix git autopep8 mypy pylint ];
    doCheck = true;
    checkPhase = "./test.sh";
  }) { }
