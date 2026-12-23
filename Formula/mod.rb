class Mod < Formula
  desc "Automated code remediation."
  homepage "https://moderne.io"
  license :public_domain
  url "https://artifacts.codegenomeproject.org/maven/io/moderne/moderne-cli/4.16.2/moderne-cli-4.16.2-modw.sh"
  sha256 "c87583a432c173b9b84904e38cb57fe8f8f747273d9f71cc915cf4c892e229f0"
  version "4.16.2"

  def install
    bin.install "moderne-cli-#{version}-modw.sh" => "modw"
    bin.install_symlink bin/"modw" => "mod"
  end

  test do
    system "#{bin}/mod", "--version"
  end
end
