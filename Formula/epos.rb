class Epos < Formula
  desc "A task and issue tracker for AI agents and their humans"
  homepage "https://github.com/php-workx/epos"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/php-workx/epos/releases/download/v0.3.1/epos_0.3.1_darwin_arm64.tar.gz"
      sha256 "1e5929673f27790f56db98f29abd02a5dc476a1a32359ae9f9ba9dc201d90432"
    else
      url "https://github.com/php-workx/epos/releases/download/v0.3.1/epos_0.3.1_darwin_amd64.tar.gz"
      sha256 "a007df35dd221241f418925dfb4768141a15bc3f2e44db2f686d631cac3275ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/php-workx/epos/releases/download/v0.3.1/epos_0.3.1_linux_arm64.tar.gz"
      sha256 "4820b61094602973c9d7d412681d8aea3e035995c44c0243dad67cb5b28a18a1"
    else
      url "https://github.com/php-workx/epos/releases/download/v0.3.1/epos_0.3.1_linux_amd64.tar.gz"
      sha256 "bd4a9d500ac27c3d6dff028783e1fdbf5f8b603c56cb957a9260fe564aab6c3d"
    end
  end

  def install
    bin.install "epos"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/epos --version")
    id = shell_output("#{bin}/epos new 'Release smoke'").strip
    refute_empty id
    assert_match "Release smoke", shell_output("#{bin}/epos show #{id}")
    assert_match id, shell_output("#{bin}/epos ready")
  end
end
