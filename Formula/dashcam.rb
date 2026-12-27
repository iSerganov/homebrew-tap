class Dashcam < Formula
  desc "Records what AI coding agents do on your Mac"
  homepage "https://github.com/iSerganov/dashcam"
  url "https://github.com/iSerganov/dashcam/releases/download/v0.1.1/dashcam-0.1.1.tar.gz"
  sha256 "12a7b1b67a479aed2b980ba13d23579583adf9fc1a8719f5417c0b793c4c10c1"
  license "Apache-2.0"

  depends_on "go" => :build
  depends_on macos: :tahoe

  def install
    # Homebrew builds in a sandbox, and macOS does not allow Swift's own sandbox inside it.
    system "make", "bin", "app", "VERSION=v#{version}", "ARCHS=#{Hardware::CPU.arch}",
           "SWIFT_FLAGS=--disable-sandbox"
    libexec.install "bin/dashcam", "bin/dashcamd", "bin/Dashcam.app"
    bin.install_symlink libexec/"dashcam"
  end

  def caveats
    <<~EOS
      To start recording, and again after each upgrade, run:
        sudo dashcam install
      It copies the programs to where only root can change them, and shows how to allow
      dashcamd Full Disk Access. Until you run it, an earlier version keeps recording.

      Before you uninstall the formula, run:
        sudo dashcam uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dashcam --version")
  end
end
