cask "tangleguard-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.40.0"
  sha256 arm:          "80f1f7bf3deba7f7aea9e8bc952f2fdf5b5e1808355c3edd57c8d1d969d78624",
         intel:        "9d924426c9ee83558345728b30f3a84b763eab276d8d514028125fb2cb54a902",
         arm64_linux:  "31ca5e8e1fbcad6dba02aa80b4654247230f33cfde4002b5c2a3751f366b4f9b",
         x86_64_linux: "6c30d73ad5c7d80aae90f79368841fd4be7cf1d726d7d56122a872e49c40da0a"

  on_macos do
    zap trash: "~/Library/Application Support/CrashReporter/tangleguard*"
  end
  on_linux do
    zap :not_required
  end

  url "https://tangleguard-cli-builds.s3.eu-central-1.amazonaws.com/v#{version}/tangleguard-cli_#{version}_#{arch}-#{os}.tar.gz"
  name "Tangleguard CLI"
  desc "Code architecture context for LLMs and humans"
  homepage "https://tangleguard.com/"

  livecheck do
    url "https://tangleguard-cli-builds.s3.eu-central-1.amazonaws.com/latest/VERSION"
    regex(/v?(\d+(?:\.\d+)+)/i)
  end

  binary "tangleguard"
end
