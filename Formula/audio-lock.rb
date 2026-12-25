class AudioLock < Formula
  desc "Keep your Mac on the microphone and speaker you choose"
  homepage "https://smithshelke.github.io/audio-lock/"
  url "https://github.com/smithshelke/audio-lock/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "ae20c51c5ecf3d921790e11f6570185c04ed51d55738e279443a7692b0916d65"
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
