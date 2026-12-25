class AudioLock < Formula
  desc "Keep your Mac on the microphone and speaker you choose"
  homepage "https://smithshelke.github.io/audio-lock/"
  url "https://github.com/smithshelke/audio-lock/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "a10d200b3f7fd358c4dd34c270878f1e340316fc12801136a5834bc426797f6d"
  license "MIT"

  depends_on macos: :monterey

  def install
    system "swiftc", "-O", "audio-lock.swift", "-o", "audio-lock"
    bin.install "audio-lock"
  end

  def caveats
    <<~EOS
      See your devices, then lock the ones you want:
        audio-lock status
        audio-lock on --mic "MacBook"

      Run "audio-lock off" before you uninstall.
    EOS
  end

  test do
    assert_match "Usage", shell_output("#{bin}/audio-lock help")
  end
end
