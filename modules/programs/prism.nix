{ config, lib, pkgs, ... }:
{
  programs.java = {
    enable = true;
    package = pkgs.jdk21;
  };
  # wenn prism mc nicht startet: in edit -> settings -> java detect version und java finden

  environment.systemPackages = [
    (pkgs.prismlauncher.override {
      jdks = [ pkgs.jdk25 pkgs.jdk21 pkgs.jdk17 pkgs.jdk8 ];
    })
  ];
}