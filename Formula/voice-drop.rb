class VoiceDrop < Formula
  desc "Global voice input for Orca: hold a hotkey, speak, text goes to your agent"
  homepage "https://github.com/tobitron11/voice-drop"
  url "https://github.com/tobitron11/voice-drop.git",
      tag:      "v0.2.1",
      revision: "cec5014e8b1abb66a61a4ff452de2846cc6d1da3"
  license "MIT"
  head "https://github.com/tobitron11/voice-drop.git", branch: "main"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    # Homebrew already sandboxes the build; SwiftPM's own sandbox cannot nest inside it.
    system "make", "app", "SWIFT_FLAGS=--disable-sandbox", "SIGN_ID=-"
    # As a zip: Homebrew rewrites the install names of every Mach-O file in the
    # keg after `install`, which would break the app's signature. `voice-drop
    # install` unpacks it into /Applications.
    system "ditto", "-c", "-k", "--keepParent", "build/Voice Drop.app", "Voice Drop.zip"
    libexec.install "Voice Drop.zip"
    bin.install "Scripts/voice-drop"
    libexec.install "Scripts/make-signing-cert.sh"
  end

  def caveats
    <<~TEXT
      Copy the app to /Applications and start it:
        voice-drop install
      Run it again after every `brew upgrade voice-drop`.

      Recommended once, so macOS keeps the permissions across upgrades
      (a self-signed identity in your login keychain; the key stays on this Mac):
        voice-drop signing-cert

      Voice Drop sends to Orca; Orca must be installed and running.
      macOS asks for Microphone (and Speech Recognition / Screen Recording when used).
    TEXT
  end

  test do
    system "ditto", "-x", "-k", libexec/"Voice Drop.zip", testpath
    assert_path_exists testpath/"Voice Drop.app/Contents/MacOS/VoiceDrop"
    system "codesign", "--verify", "--strict", testpath/"Voice Drop.app"
  end
end
