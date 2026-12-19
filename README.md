# Dongju Noh · Academic portfolio

경제학과 다중 에이전트 연구를 소개하는 영문 개인 사이트의 구현 명세다. 현재는 문서와 콘텐츠 초안만 포함한다. 사이트 빌드와 배포는 후속 단계다.

## 문서 지도
- [AGENTS.md](AGENTS.md) — 로컬과 Cloud의 공통 작업 절차
- [사이트 목적과 콘텐츠 규칙](docs/project-context.md)
- [화면 설계](docs/design.md)
- [구현 순서와 검증](docs/roadmap.md)
- [구조 결정 기록](docs/decisions.md)

## 첫 Codex 작업
> AGENTS.md와 docs를 읽고 roadmap의 M1만 구현해. 기존 변경을 보존하고 루트에서 Jekyll을 빌드해. 홈과 상세 페이지, 공개 제외 파일을 검사하고 결과와 미확인 사항을 보고해. 배포하지 마.

## M1 구현 후 로컬 확인
Ruby와 Bundler가 설치된 환경에서 저장소 루트에서 실행한다. 첫 설치에는 의존성 다운로드가 필요하다.

```sh
bundle install
bundle exec jekyll build --trace
bundle exec jekyll serve
```

브라우저에서 http://127.0.0.1:4000/ 을 연다. _config.yml을 바꾸면 서버를 다시 시작한다. Cloud에서는 설치 단계에서 같은 Gemfile.lock을 사용한다. 브라우저를 사용할 수 없으면 생성 HTML 검사를 수행하고 화면 검증은 미실시로 남긴다.

## 작업 공유
로컬과 Cloud는 원격에 반영된 브랜치를 기준으로 작업한다. 작업별 브랜치를 나누고 같은 파일을 동시에 수정하지 않는다. 공개할 자료만 원격에 올린다. 기존 README가 있으면 이 문서의 필요한 절만 병합한다.
