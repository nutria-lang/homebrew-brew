class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.53.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.53.0/nutria-v0.53.0-darwin-arm64.tar.gz"
      sha256 "c198b06317bd041b3d96ec0430987a1b10985f4bbd9fc7f54051e8270f2570e4"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.53.0/nutria-v0.53.0-darwin-amd64.tar.gz"
      sha256 "06fbd6eb55c01434f02c0b94e4366eda742dab59a80d799a90d141e169c0bf85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.53.0/nutria-v0.53.0-linux-arm64.tar.gz"
      sha256 "da4ac3f63099d8fb26e91cd36bfd5253b6cd49a1c8ca8f5e397f996973a5ee29"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.53.0/nutria-v0.53.0-linux-amd64.tar.gz"
      sha256 "ddd7bfdae44a5bafcba43eeeeea6da548379bd3a4d60ebe34300ef1a98d1ebee"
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
