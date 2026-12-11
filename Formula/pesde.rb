class Pesde < Formula
  desc "Package manager for the Luau programming language"
  homepage "https://github.com/pesde-pkg/pesde"
  version "0.7.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pesde-pkg/pesde/releases/download/v0.7.6%2Bregistry.0.2.4/pesde-0.7.6-macos-aarch64.zip"
      sha256 "c0432237c30712f4e9e71c140d48986335349bddf4c993092cb9a7b1d46f69f0"
    end
    on_intel do
      url "https://github.com/pesde-pkg/pesde/releases/download/v0.7.6%2Bregistry.0.2.4/pesde-0.7.6-macos-x86_64.zip"
      sha256 "42cf3d78c8b918950313756111039a31b0155a6790db0315a87bf40352a0e5a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pesde-pkg/pesde/releases/download/v0.7.6%2Bregistry.0.2.4/pesde-0.7.6-linux-aarch64.zip"
      sha256 "a08df3558f97c4f33544b4b34545d05361adead234a24fa242ee22e30b0410b6"
    end
    on_intel do
      url "https://github.com/pesde-pkg/pesde/releases/download/v0.7.6%2Bregistry.0.2.4/pesde-0.7.6-linux-x86_64.zip"
      sha256 "4291983ef066a62598fb37e7b2d148da566c8fe7e5a82f7a311f2affe26b9979"
    end
  end

  def install
    libexec.install "pesde"
    # The first run does the documented install: copy pesde into ~/.pesde/bin.
    # Later runs use that copy, so `pesde self-upgrade` takes effect.
    (bin/"pesde").write <<~SH
      #!/bin/sh
      if [ "$1" = "self-install" ]; then
        exec "#{opt_libexec}/pesde" "$@"
      fi
      if [ ! -x "$HOME/.pesde/bin/pesde" ]; then
        "#{opt_libexec}/pesde" self-install >&2 || exit $?
      fi
      exec "$HOME/.pesde/bin/pesde" "$@"
    SH
  end

  def caveats
    <<~EOS
      The first time you run pesde, it copies itself to ~/.pesde/bin.
      To use tools installed by pesde, add this line to your shell profile:
        export PATH="$PATH:$HOME/.pesde/bin"
      Update with `pesde self-upgrade`. `brew upgrade` does not replace the
      copy in ~/.pesde/bin; run `pesde self-install` afterward if you want that.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{libexec}/pesde -v")
  end
end
