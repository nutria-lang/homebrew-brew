class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.54.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.54.0/nutria-v0.54.0-darwin-arm64.tar.gz"
      sha256 "2a58d82e9f53a4e0dbab5c00a04e898f6d06db2f2cb45042c7ec2664bda392f7"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.54.0/nutria-v0.54.0-darwin-amd64.tar.gz"
      sha256 "d53c5dbf94e3bf0c1993e0eb1828bcd2a076cf111a793b23215881b558f0b606"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.54.0/nutria-v0.54.0-linux-arm64.tar.gz"
      sha256 "3e4e30a4feabe2bcc9514bfc0380d2626d7f6b840eee006d877690827aa10fb9"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.54.0/nutria-v0.54.0-linux-amd64.tar.gz"
      sha256 "fb2df8bb029f0b7d8fdad6b594cd8c6f2a57c1a5d737d2b8f0504eec9b7fa3dc"
    end
  end

  def install
    bin.install "nutria"
    prefix.install "LICENSE", "NOTICE", "licenses"
  end

  test do
    assert_equal "nutria v#{version}\n", shell_output("#{bin}/nutria --version")
    (testpath/"hello.nutria").write <<~NUTRIA
      pkg main

      fun Main() { Println("Hello, Nutria!") }
    NUTRIA
    assert_equal "Hello, Nutria!\n", shell_output("#{bin}/nutria hello.nutria")
  end
end
