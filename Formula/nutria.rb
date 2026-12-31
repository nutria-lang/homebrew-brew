class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.59.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.59.0/nutria-v0.59.0-darwin-arm64.tar.gz"
      sha256 "b0215c34b418d17fe721e097200bce4e8d538a22819d38c14ef4289082eda0d9"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.59.0/nutria-v0.59.0-darwin-amd64.tar.gz"
      sha256 "5c3e6c90aa7902701a41dcda205bb67d7748b6a75b4d3fc11c7f072f0c144e15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.59.0/nutria-v0.59.0-linux-arm64.tar.gz"
      sha256 "3c4a66b5123672561617c5ad7987441d9b97fe1b5ec981a328383830d5afb535"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.59.0/nutria-v0.59.0-linux-amd64.tar.gz"
      sha256 "658f967b6e8aaf579a541c00e96fdbe963b32e3d6e9f8e50c1f90fe8254f7a74"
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
