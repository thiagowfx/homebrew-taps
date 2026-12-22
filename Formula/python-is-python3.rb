class PythonIsPython3 < Formula
  desc "Make python point to python3"
  homepage "https://github.com/thiagowfx/homebrew-taps"
  url "file:///dev/null"
  version "1.0"
  sha256 "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"

  depends_on "python"

  def install
    # Symlink via the stable opt path; install_symlink resolves to the
    # versioned Cellar path, which breaks on every python upgrade.
    bin.mkpath
    (bin/"python").make_symlink HOMEBREW_PREFIX/"opt/python/bin/python3"
    (bin/"pip").make_symlink HOMEBREW_PREFIX/"opt/python/bin/pip3"
  end

  test do
    system bin/"python", "--version"
  end
end
