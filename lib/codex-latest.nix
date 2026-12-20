{ lib, inputs }:
let
  packages = inputs.self.nixosConfigurations.WSdlly02-PC.config.environment.systemPackages;
in
lib.findSingle (p: lib.hasPrefix "codex-desktop" (p.pname or ""))
  (throw "Package not found: codex-desktop")
  (throw "Multiple packages found: codex-desktop")
  packages
