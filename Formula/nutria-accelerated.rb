class NutriaAccelerated < Formula
  desc "Experimental accelerated native edition of Nutria"
  homepage "https://nutrialang.org/"
  version "0.57.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.57.0/nutria-accelerated-v0.57.0-darwin-arm64.tar.gz"
      sha256 "e951a20d25dfd8eebf85ab80f20e7f6388375ff4c30ca5804e8390285b67f0a1"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.57.0/nutria-accelerated-v0.57.0-darwin-amd64.tar.gz"
      sha256 "b35d8a011fc31b01b8178848430ad55fa842044b1281882833fccb26b101a9c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.57.0/nutria-accelerated-v0.57.0-linux-arm64.tar.gz"
      sha256 "dc599f3014a4bed615a5131720bd123a2fdc9a7f46d529e5274bc8f3a3ace6b8"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.57.0/nutria-accelerated-v0.57.0-linux-amd64.tar.gz"
      sha256 "83e5328f83d629c32e99b661ca4d53bed81acc233b222eb163c04e556786aac3"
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
