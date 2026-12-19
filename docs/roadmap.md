# 구현 단계와 완료 조건

- [x] M0 · 작업 지침, 화면 명세, 콘텐츠 초안 작성
- [x] M1 · 빌드 가능한 기본 사이트
- [ ] M2 · 콘텐츠와 화면 검수
- [ ] M3 · 공개 배포 및 실사이트 확인

## M1
[빌드 검사와 화면 검토 기록](m1-review.md)

Gemfile에 github-pages를 사용하고 잠금 파일을 포함한다. _config.yml, index.html, _layouts/default.html과 page.html, _includes, assets/css, .gitignore를 만든다. page는 default를 상속하고 key별 항목을 렌더링한다. 내부 URL에 relative_url을 적용한다. _config.yml의 exclude에는 docs, AGENTS.md, README.md, Gemfile, Gemfile.lock, vendor, node_modules, scripts를 포함한다. 빌드 산출물과 로컬 캐시는 무시한다.

README의 빌드 후 아래 검사를 실행한다.

```sh
set -eu
for page in index profile/index research/index projects/index; do
  test -s "_site/$page.html"
done
for path in docs AGENTS.md AGENTS.html README.md README.html awards; do
  test ! -e "_site/$path"
done
grep -q 'Dongju Noh' _site/index.html
grep -q 'research/#va-mas' _site/index.html
grep -q 'id="va-mas"' _site/research/index.html
```

위 검사는 초기 콘텐츠 기준이다. 수상 공개나 대표 연구 교체 시 기대값을 함께 바꾼다. 생성 HTML의 모든 내부 링크와 앵커를 검사하고 누락 경로를 보고한다.

## M2
- [ ] 이름과 소속, 연구 상태, 수상 주체와 연도, 각 프로젝트에서의 역할을 작성자 자료와 대조한다.
- [ ] 로그아웃 상태에서 링크를 열고 학번 등 개인정보가 포함된 보고서 링크는 제외한다.
- [ ] 375px와 1440px에서 홈과 상세 페이지를 확인한다. 가로 스크롤, 잘림, 빈 메뉴가 없어야 한다.
- [ ] 키보드만으로 연구 상세로 이동하고 홈으로 돌아온다. 결과와 스크린샷을 검토 기록에 남긴다.

## M3
공개 요청 후 실제 저장소 이름과 기본 브랜치를 확인한다. Pages 소스를 해당 브랜치의 루트로 설정한다. 사용자 사이트는 baseurl을 빈 값으로, 프로젝트 사이트는 저장소 경로로 맞춘다. 배포 성공 후 실제 URL에서 홈, 상세 페이지, CSS, 앵커와 제외 경로를 재검사한다. 오류 시 마지막 정상 변경으로 되돌리는 커밋을 제안한다.
