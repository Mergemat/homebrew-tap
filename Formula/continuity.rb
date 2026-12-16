class Continuity < Formula
  desc "Set up and run a self-hosted gateway for Celare"
  homepage "https://github.com/Mergemat/continuity"
  url "https://github.com/Mergemat/continuity/releases/download/v0.2.1/continuity-0.2.1-macos-universal.tar.gz"
  version "0.2.1"
  sha256 "eaf4c12ed77d72d4c0d1c4c35f7281cf96d288d805d4042be366706bd7cdd5c0"
  license "GPL-3.0-or-later"

  depends_on macos: :sonoma

  def install
    bin.install "continuity", "continuity-check", "continuity-core"
    doc.install "THIRD_PARTY_NOTICES"
  end

  test do
    %w[continuity continuity-check continuity-core].each do |name|
      assert_match "#{name} #{version} (", shell_output("#{bin}/#{name} --version")
    end
    assert_match "Dry run.", shell_output("#{bin}/continuity setup --dry-run root@192.0.2.1")
  end
end
