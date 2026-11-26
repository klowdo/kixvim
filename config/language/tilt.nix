{pkgs, ...}: {
  # Tiltfiles are Starlark scripts, with a Tilt-specific language server.
  filetype.filename.Tiltfile = "tiltfile";

  extraConfigLua = ''
    vim.treesitter.language.register('starlark', 'tiltfile')
  '';

  lsp.servers.tilt = {
    enable = true;
    package = pkgs.tilt;
    config = {
      cmd = ["tilt" "lsp" "start"];
      filetypes = ["tiltfile"];
      root_markers = ["Tiltfile" ".git"];
    };
  };
}
