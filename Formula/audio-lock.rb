class AudioLock < Formula
  desc "Keep your Mac on the microphone and speaker you choose"
  homepage "https://smithshelke.github.io/audio-lock/"
  url "https://github.com/smithshelke/audio-lock/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "326a01161aacbca1a1373e69127d5a4e6a648f1ccb76d45f3df1552cf381a445"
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
