{ lib, pkgs, ... }:
let
  inherit (lib.nixvim) toLuaObject;
  rootMarkers = [
    "settings.gradle"
    "settings.gradle.kts"
    "pom.xml"
    "mvnw"
    "gradlew"
    "build.gradle"
    "build.gradle.kts"
    ".project"
    ".classpath"
    ".git"
  ];
in
{
  filetype.pattern = {
    ".classpath" = "xml";
    ".project" = "xml";
  };

  plugins = {
    # jdtls = { enable = true; };
    java = {
      enable = true;
      settings = {
        root_markers = rootMarkers;
        # JDK dikelola Nix/devenv, jangan biarkan nvim-java download JDK sendiri.
        jdk.auto_install = false;
      };
    };

    spring-boot = {
      enable = true;
      settings.server = {
        root_dir.__raw = "vim.fs.root(0, ${toLuaObject rootMarkers})";
      };
    };

    lsp.servers = {
      jdtls = {
        enable = true;
        extraOptions = {
          root_markers = rootMarkers;
        };
        settings = {
          java = {
            signatureHelp.enabled = true;
            inlayHints.parameterNames.enabled = "all";
            contentProvider.preferred = "fernflower";
            completion.favoriteStaticMembers = [
              "org.hamcrest.MatcherAssert.assertThat"
              "org.hamcrest.Matchers.*"
              "org.hamcrest.CoreMatchers.*"
              "org.junit.jupiter.api.Assertions.*"
              "java.util.Objects.requireNonNull"
              "java.util.Objects.requireNonNullElse"
              "org.mockito.Mockito.*"
            ];
          };
        };
      };
    };

    conform-nvim.settings.formatters_by_ft = {
      # Kosongkan agar fallback ke jdtls LSP formatter, atau aktifkan google-java-format
      # java = [ "google-java-format" ];
    };
  };

  # extraPackages = with pkgs; [
  #   google-java-format
  # ];
}
