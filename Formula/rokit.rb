class Rokit < Formula
  desc "Toolchain manager for Roblox projects"
  homepage "https://github.com/rojo-rbx/rokit"
  version "1.2.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rojo-rbx/rokit/releases/download/v1.2.0/rokit-1.2.0-macos-aarch64.zip"
      sha256 "eb8e6b4f8026db2b80ad0887c50f342958ecdbacbdeda2fd6028b3c4f774a3ee"
    end
    on_intel do
      url "https://github.com/rojo-rbx/rokit/releases/download/v1.2.0/rokit-1.2.0-macos-x86_64.zip"
      sha256 "9643ca30421e9c3dda1f4996bb03b3a43b08dfdc17c28198843e2233e446ba10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rojo-rbx/rokit/releases/download/v1.2.0/rokit-1.2.0-linux-aarch64.zip"
      sha256 "b9ba200dd70620d9dbc11bbb0b368a62c6891328e6bc5fab4b7f68200089553a"
    end
    on_intel do
      url "https://github.com/rojo-rbx/rokit/releases/download/v1.2.0/rokit-1.2.0-linux-x86_64.zip"
      sha256 "951a7f3ec3d2a5e021fd1867d32f69f010ee4c2927f644b759578afc59c65fc0"
    end
  end

  def install
    libexec.install "rokit"
    # The first run does what the install script did: set up ~/.rokit and PATH.
    (bin/"rokit").write <<~SH
      #!/bin/sh
      if [ ! -e "$HOME/.rokit/bin/rokit" ] && [ "$1" != "self-install" ]; then
        "#{opt_libexec}/rokit" self-install >&2 || exit $?
      fi
      exec "#{opt_libexec}/rokit" "$@"
    SH
  end

  def caveats
    <<~EOS
      The first time you run rokit, it sets up ~/.rokit and adds it to your PATH.
      Open a new terminal afterward.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{libexec}/rokit --version")
  end
end
