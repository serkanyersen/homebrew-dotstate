class Dotstate < Formula
  desc "Modern, secure, and user-friendly dotfile manager built with Rust"
  homepage "https://github.com/serkanyersen/dotstate"
  # Explicit, because Homebrew misreads the version from the x86_64 archive name ("64-apple-darwin")
  version "0.4.1"
  license "MIT"
  # Installs from before the explicit version count as older
  version_scheme 1
  head "https://github.com/serkanyersen/dotstate.git", branch: "main"

  # Prebuilt binary for each platform
  # URLs and SHA256s are automatically updated by GitHub Actions on release
  on_macos do
    on_intel do
      url "https://github.com/serkanyersen/dotstate/releases/download/v0.4.1/dotstate-x86_64-apple-darwin.tar.gz"
      sha256 "e26cbc8d46d94ca53bae9744dd02f34ceac833bfea7f52ccc842b939cb953716"
    end
    on_arm do
      url "https://github.com/serkanyersen/dotstate/releases/download/v0.4.1/dotstate-aarch64-apple-darwin.tar.gz"
      sha256 "31787326ea2be7fb670b93a7ffcfa166260fc11529cc656cab51be4ce5a9a178"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/serkanyersen/dotstate/releases/download/v0.4.1/dotstate-x86_64-unknown-linux-musl.tar.gz"
      sha256 "310e06346f365defe69f8fc9207563618a27fc91bf5cfae276003a6c602fa506"
    end
    on_arm do
      url "https://github.com/serkanyersen/dotstate/releases/download/v0.4.1/dotstate-aarch64-unknown-linux-musl.tar.gz"
      sha256 "85adcb113a1b57e91f5cd9eb25ab54a9ffeebecf9ca5d84025a4471a4030ce39"
    end
  end

  # No build dependencies needed - we're using pre-built binaries
  # Removed: depends_on "rust" => :build

  def install
    # Extract the binary from the tar.gz archive
    # The archive contains just the binary at the root
    bin.install "dotstate"
  end

  test do
    assert_match "dotstate", shell_output("#{bin}/dotstate --version")
  end
end
