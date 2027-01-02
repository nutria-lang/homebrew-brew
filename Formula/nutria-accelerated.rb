class NutriaAccelerated < Formula
  desc "Experimental accelerated native edition of Nutria"
  homepage "https://nutrialang.org/"
  version "0.61.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.61.0/nutria-accelerated-v0.61.0-darwin-arm64.tar.gz"
      sha256 "b76959685da966ac606b259507af62eb6c95754dd355f20f9669d9a872935a26"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.61.0/nutria-accelerated-v0.61.0-darwin-amd64.tar.gz"
      sha256 "cb72ced2986a8f5ad6d5db6683b56e2188832872a4f14c171372d05569f140e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.61.0/nutria-accelerated-v0.61.0-linux-arm64.tar.gz"
      sha256 "f6addd988c55f978546d2a294ed5d75013a6855f2a110a640532943f45935641"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.61.0/nutria-accelerated-v0.61.0-linux-amd64.tar.gz"
      sha256 "ab39bc499832d7c4dd91ed6a158521b6c231311f6436c65589030bb959f84fc7"
    end
  end

  def install
    bin.install "nutria-accelerated"
    prefix.install "LICENSE", "NOTICE", "licenses"
  end

  test do
    assert_equal "nutria v#{version}\n", shell_output("#{bin}/nutria-accelerated --version")
    (testpath/"hello.nutria").write <<~NUTRIA
      pkg main

      fun Main() { Println("Hello, Nutria!") }
    NUTRIA
    assert_equal "Hello, Nutria!\n", shell_output("#{bin}/nutria-accelerated --experimental-vm hello.nutria")
  end
end
