class VimIsNvim < Formula
  desc "Make vim point to nvim"
  homepage "https://github.com/thiagowfx/homebrew-taps"
  url "file:///dev/null"
  version "1.0"
  sha256 "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"

  depends_on "neovim"

  def install
    # Symlink via the stable opt path; install_symlink resolves to the
    # versioned Cellar path, which breaks on every neovim upgrade.
    bin.mkpath
    (bin/"vim").make_symlink HOMEBREW_PREFIX/"opt/neovim/bin/nvim"
  end

  test do
    system bin/"vim", "--version"
  end
end
