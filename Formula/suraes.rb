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
      url "https://github.com/ilhamelmujib/suraes/releases/download/v0.6.0/suraes-0.6.0-aarch64-macos.tar.gz"
      sha256 "fec84dae73ba5e63690579c891176601ca4b456d739e3ccea4f2b92e22a09dbb"
    end
    on_intel do
      url "https://github.com/ilhamelmujib/suraes/releases/download/v0.6.0/suraes-0.6.0-x86_64-macos.tar.gz"
      sha256 "6ea4949ccad0b8751a69aa0c6fd3546687a9281e534a35764fb07c929e9a85b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilhamelmujib/suraes/releases/download/v0.6.0/suraes-0.6.0-aarch64-linux.tar.gz"
      sha256 "2608e75a496194f70014bc6aa2ed0c5ff9744c67ccd34b831844e9dcda96ec6f"
    end
    on_intel do
      url "https://github.com/ilhamelmujib/suraes/releases/download/v0.6.0/suraes-0.6.0-x86_64-linux.tar.gz"
      sha256 "302e10ca31326e91efa4bdf588718123acce6d8bb5509cbee222cf4423bc56d0"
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
