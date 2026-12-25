class AudioLock < Formula
  desc "Keep your Mac on the microphone and speaker you choose"
  homepage "https://smithshelke.github.io/audio-lock/"
  url "https://github.com/smithshelke/audio-lock/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "be654cfa3b548f2c7beb1d7306abe9dd5e0873f7b4fbf2e3573b84acfa30d02a"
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
