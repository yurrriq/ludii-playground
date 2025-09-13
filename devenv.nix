{
  config,
  lib,
  pkgs,
  ...
}:

{
  env = {
    CLASSPATH = "${config.env.LUDII_JAR}:.";
    LUDII_JAR = config.outputs.Ludii.jar;
  };

  git-hooks.hooks = {
    deadnix = {
      enable = true;
      settings.edit = true;
    };
    nixfmt-rfc-style.enable = true;
    prettier.enable = true;
    statix.enable = true;
  };

  languages = {
    java.enable = true;
    nix.enable = true;
  };

  outputs = {
    Ludii.jar = pkgs.fetchurl {
      url = "https://ludii.games/downloads/Ludii-1.3.14.jar";
      sha256 = "sha256-JIqL3oAfNHvDgKSVf9tIAStL3yNKVZHJv3R5kT1zBo4=";
    };
  };

  scripts.ludii.exec = ''
    ${lib.getExe config.languages.java.jdk.package} \
      -jar ${config.outputs.Ludii.jar} \
      "$@"
  '';
}
