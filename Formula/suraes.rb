# The suraes programming language: https://ilhamelmujib.github.io/suraes/
# Written by tools/homebrew.sh from the release's SHA256SUMS; do not edit by hand.
class Suraes < Formula
  desc "Compiled programming language for AI and systems work"
  homepage "https://ilhamelmujib.github.io/suraes/"
  # the binaries are under the suraes Binary License; the standard library, the
  # examples and the documentation in the archive under Apache-2.0
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ilhamelmujib/suraes/releases/download/v0.5.0/suraes-0.5.0-aarch64-macos.tar.gz"
      sha256 "ef5cf74057fbea9426a62657d01f037212aabc97dfe5c5e1e785dc26710957ae"
    end
    on_intel do
      url "https://github.com/ilhamelmujib/suraes/releases/download/v0.5.0/suraes-0.5.0-x86_64-macos.tar.gz"
      sha256 "53a1fc52ff4f2b387105894be62cf2cb6b7121e6416b03f5b5fe5ef74bd265ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilhamelmujib/suraes/releases/download/v0.5.0/suraes-0.5.0-aarch64-linux.tar.gz"
      sha256 "d3ca7ccbedf2ecf05fb08d2eba846dc8ef2e197b0e1dbf970dfecc0cfbe6cf24"
    end
    on_intel do
      url "https://github.com/ilhamelmujib/suraes/releases/download/v0.5.0/suraes-0.5.0-x86_64-linux.tar.gz"
      sha256 "8e7c5e2267f37f58eb4f8344c3a7217865038387594e9f62a1a05c16fb13163f"
    end
  end

  def install
    bin.install "bin/suraes"
    pkgshare.install "examples"
    doc.install "README.md", "CHANGELOG.md"
    prefix.install "LICENSE", "LICENSE-APACHE", "LICENSE-BINARY.md"
  end

  def caveats
    s = <<~TEXT
      suraes links programs with the system C toolchain (cc): on macOS the Xcode
      Command Line Tools (xcode-select --install).
      Examples: #{opt_pkgshare}/examples
    TEXT
    on_linux do
      s += "On Linux, suraes needs glibc 2.38 or newer (Ubuntu 24.04, Debian 13) and gcc.\n"
    end
    s
  end

  test do
    (testpath/"hello.sur").write <<~SURAES
      fun main() {
          print("hello from suraes {6 * 7}")
      }
    SURAES
    assert_match "suraes #{version}", shell_output("#{bin}/suraes version")
    assert_equal "hello from suraes 42\n", shell_output("#{bin}/suraes run #{testpath}/hello.sur")
  end
end
