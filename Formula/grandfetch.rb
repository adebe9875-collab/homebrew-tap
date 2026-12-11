class Grandfetch < Formula
  desc "Customizable cross-platform system information tool for the terminal"
  homepage "https://github.com/adebe9875-collab/Grandfetch"
  url "https://github.com/adebe9875-collab/Grandfetch/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "4a59be2ca4c54f3d128cf4254a5cd0fc9c9d9928633a4957348d645b8a248068 "
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system bin/"grandfetch", "--version"
  end
end
