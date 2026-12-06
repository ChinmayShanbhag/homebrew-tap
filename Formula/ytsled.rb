class Ytsled < Formula
  desc "Archive, clean, and search yt-dlp transcripts"
  homepage "https://github.com/ChinmayShanbhag/ytsled"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ChinmayShanbhag/ytsled/releases/download/v0.4.1/ytsled-aarch64-apple-darwin.tar.gz"
      sha256 "fad6e9308b489e9152b165c9b0ce2c577322a566d0fa85e0654b8000cb4520c5"
    end
    on_intel do
      url "https://github.com/ChinmayShanbhag/ytsled/releases/download/v0.4.1/ytsled-x86_64-apple-darwin.tar.gz"
      sha256 "131801259e27d92214462fdd640a08bce875fcf855da3b8ed8538c356b1128ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ChinmayShanbhag/ytsled/releases/download/v0.4.1/ytsled-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f0f14b86314bc4b3d87ef4372a2b518d32546f121c9cfa88f88cd8d81d0d5882"
    end
    on_intel do
      url "https://github.com/ChinmayShanbhag/ytsled/releases/download/v0.4.1/ytsled-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d6733292505ff5ca3d35924f0c12ecc7a6517aeab6af46964ba3bf414ff11a36"
    end
  end

  def install
    bin.install "ytsled"
  end

  test do
    assert_match "ytsled #{version}", shell_output("#{bin}/ytsled --version")
  end
end
