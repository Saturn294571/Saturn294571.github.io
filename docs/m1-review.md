# M1 검토 기록

기준은 Saturn294571.github.io의 4151ec2이며 작업 브랜치는 feature/m1이다. 로컬 빌드만 검토했다.

## 연구 내용 대조

- VA-MAS main 3d07f82의 README와 doc/research/README.md에서 VillagerAgent 기반 Minecraft 환경, 행동 선택과 작업 배정 연구를 확인했다. 작업이 막혔을 때의 보고 방식 세 가지는 작성자 초안에 있는 향후 비교 계획이다. 해당 비교의 구현이나 결과는 확인하지 못했다.
- LLM-Economist my-experiment ea75150의 llm_economist/main.py, agents/llm_agent.py, utils/lhf_selector.py에서 단일 에이전트의 생산량·가격·이윤 계산과 최근 이력 및 지표 상위 이력의 선택을 확인했다. 짧은 프롬프트가 기준 이윤 대부분을 유지했다는 결론은 대조할 실험 기록이 없어 제외했다.
- 정적 코드 검토만 수행했다. 연구 상태는 작성자 초안 기준이다. M2에서 소속과 기여 범위, 완료 상태, 프로젝트 근거 및 외부 링크의 공개 적합성을 확인한다. 수상, CV, 연락처는 공개 대상에서 제외했다.

## 빌드 및 화면 검사

- Ruby 3.3.7, Bundler 2.5.22, github-pages 233, Jekyll 3.10.0에서 확인했다. 인덱스 접속 제한으로 RubyGems 패키지를 체크섬 대조 후 로컬 설치했다. 현재 Cloud에서는 PATH 앞에 /workspace/work/ruby/bin을 추가한다.
- bundle exec jekyll build --trace와 roadmap의 M1 셸 검사를 통과했다. 산출물은 HTML 4개와 CSS 1개다. 유지보수 문서, 설치 파일, 스크립트, 수상 경로는 생성되지 않았다.
- bundle exec ruby scripts/check.rb에서 내부 참조 23건이 모두 유효했다. 대표 연구 두 건의 앵커, 프로필 본문 일치, 연구 2건과 프로젝트 3건의 상세 렌더링을 확인했다.
- Chromium에서 JavaScript를 끄고 두 화면 폭에서 가로 넘침, 잘림, 빈 메뉴가 없음을 확인했다. Tab과 Enter로 홈에서 첫 연구 상세로 이동하고 이름 링크로 돌아왔다. 화면은 전체 높이로 캡처했다.

| 화면 | 375px | 1440px |
|---|---|---|
| home | [모바일](screenshots/home-375.png) | [데스크톱](screenshots/home-1440.png) |
| profile | [모바일](screenshots/profile-375.png) | [데스크톱](screenshots/profile-1440.png) |
| research | [모바일](screenshots/research-375.png) | [데스크톱](screenshots/research-1440.png) |
| projects | [모바일](screenshots/projects-375.png) | [데스크톱](screenshots/projects-1440.png) |
