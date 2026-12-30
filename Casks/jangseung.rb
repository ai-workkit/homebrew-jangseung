cask "jangseung" do
  arch arm: "arm64", intel: "x64"

  version "0.7.0"
  sha256 arm:   "c260e64ecb06525381545e053cb3d16ed4e2a195f026526a0454961bfe7d5019",
         intel: "988ef68e5d5d379279b7ba1840ac61993892f76c5484f954085d6ccd09561d94"

  url "https://github.com/ai-workkit/jangseung/releases/download/v#{version}/jangseung-#{version}-darwin-#{arch}.tar.gz"
  name "jangseung"
  desc "AI 코딩 에이전트의 완료 선언을 믿지 않고 확인하는 터미널 작업대"
  homepage "https://github.com/ai-workkit/jangseung"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  binary "jangseung/bin/jangseung"

  # 서명·공증하지 않은 묶음이라 받은 파일의 격리 표시를 지운다. 무결성은 위 sha256이 확인한다
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-drs", "com.apple.quarantine", "{{staged_path}}/jangseung"],
        writable_paths: ["jangseung"]
  end

  caveats <<~EOS
    터미널에서 jangseung 을 치면 스튜디오를 띄우고 desk를 엽니다.
    Docker(Colima 또는 Docker Desktop)와 로그인한 Claude Code CLI가 필요합니다.
    새 판은 jangseung update 로 받습니다.
  EOS
end
