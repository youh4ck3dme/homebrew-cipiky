class Cipiky < Formula
  desc "Čipiky – empatický a technický sprievodca"
  homepage "https://github.com/youh4ck3dme/cipiky"
  url "https://github.com/youh4ck3dme/cipiky/releases/download/1.0.0/cipiky_bundle.zip"
  sha256 "b1be177c114ccfdfd13f7fd241956d7f1f653225ade15366065f0abf63b33014"
  version "1.0.0"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"persona.json" => "cipiky_persona.json"
    bin.install_symlink libexec/"prompt_template.md" => "cipiky_prompt.md"
    bin.install_symlink libexec/"cipiky_api.yaml" => "cipiky_api.yaml"
    bin.install_symlink libexec/"digital_seal.txt" => "cipiky_seal.txt"
  end

  test do
    assert_predicate libexec/"persona.json", :exist?
  end
end
