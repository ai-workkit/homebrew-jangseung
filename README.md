# homebrew-jangseung

[jangseung](https://github.com/ai-workkit/jangseung)의 Homebrew tap입니다.

```sh
brew install --cask ai-workkit/jangseung/jangseung
jangseung
```

- macOS 13 이상, Apple Silicon(arm64)과 Intel(x64)
- Docker(Colima 또는 Docker Desktop)와 로그인한 Claude Code CLI가 필요함
- 새 판: `jangseung update`(설치한 tap의 이름으로 `brew upgrade --cask <tap>/jangseung`을 부름)
- 2026-12-29에 조직 이름이 `ai-workkit`으로 바뀌었습니다(저장소는 2026-12-23에 `dj258255`에서 옮겨 왔습니다). 그 전에 설치했으면 Homebrew가 다음 갱신 때 tap 이름을 `ai-workkit/jangseung`으로 바꾸는데, 새 이름은 믿는 tap이 아니라서 거절됩니다. 한 번만 `brew trust --tap ai-workkit/jangseung` 뒤 `brew upgrade --cask ai-workkit/jangseung/jangseung`으로 올리세요(v0.5.0의 `jangseung update`는 옛 이름으로 올리다 실패합니다. 본 저장소 트러블슈팅 1240).

## 서명과 격리 표시

묶음은 Apple 서명·공증을 하지 않았습니다. 설치 단계(`postflight_steps`)에서 받은 파일의 격리 표시(`com.apple.quarantine`)를 지웁니다. 받은 파일은 cask에 적힌 sha256으로 확인합니다.

## 자동 갱신

`.github/workflows/bump.yml`이 한 시간마다 본 저장소의 최신 안정 릴리스를 읽어 cask의 `version`·`sha256`을 고칩니다. 사전 배포 판과 묶음이 없는 릴리스는 건너뜁니다. 판을 내리지 않습니다.
