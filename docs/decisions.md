# 구조 결정 기록

## D01 · 루트에서 Jekyll 빌드
GitHub Pages의 브랜치 배포를 기본으로 한다. docs는 유지보수 문서용이다. src와 public의 역할은 _layouts, _includes, assets와 생성물 _site로 나눈다. 별도 복사 단계가 없다. 빌드 제외는 저장소 접근을 제한하지 않는다.

## D02 · 공통 소개와 상세 근거 분리
홈에는 소개와 대표 연구만 둔다. 연구, 프로젝트, 수상은 각각의 페이지에서 관리한다. 항목 수가 늘어 개별 URL이 필요하면 Jekyll collections로 전환하고 기존 앵커를 유지한다.

## D03 · 첫 버전의 범위
영어 단일 언어와 정적 내비게이션으로 시작한다. 검색, 블로그, 분석 스크립트, 다국어는 필요가 생길 때 검토한다. 빈 수상 페이지와 검증 전 CV 다운로드는 숨긴다.

## 참고
- [Jekyll 디렉터리 구조](https://jekyllrb.com/docs/structure/)
- [GitHub Pages 배포 소스](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site)
