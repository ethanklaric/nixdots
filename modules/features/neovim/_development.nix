{pkgs, ...}: {
  config.vim = {
    languages = {
      typescript.enable = true;
      tsx.enable = true;
      # astro.enable = true;

      css.enable = true;
      html.enable = true;
      json.enable = true;
    };

    lsp = {
      presets.tailwindcss-language-server.enable = true;
    };

    luaConfigRC.astro-lsp = ''
      vim.lsp.config("astro", {
        cmd = {
          "${pkgs.astro-language-server}/bin/astro-ls",
          "--stdio",
        },

        filetypes = { "astro" },

        init_options = {
          typescript = {
            tsdk = "${pkgs.typescript_5}/lib/node_modules/typescript/lib",
          },
        },
      })

      vim.lsp.enable("astro")
    '';
  };
}
