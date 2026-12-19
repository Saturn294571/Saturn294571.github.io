# 사이트 목적과 콘텐츠 규칙

연구실 교수와 연구 동료가 짧은 방문으로 Dongju Noh의 관심 질문, 실제 기여, 확인 가능한 결과물을 찾을 수 있게 한다. 특정 지원처나 입시 일정에 의존하지 않는 개인 사이트다.

| 경로 | 질문 | 원본과 노출 규칙 |
|---|---|---|
| / | 누구이고 무엇을 탐구하는가? | index.html에서 profile 본문과 대표 연구 최대 2건의 제목·요약을 읽는다. GitHub를 연결한다. |
| /research/ | 어떤 문제를 어떻게 연구했는가? | research.md의 연구 항목과 본문. 진행 상태와 향후 질문을 구분한다. |
| /projects/ | 직접 분석하거나 만든 것은 무엇인가? | projects.md의 프로젝트, 본인 역할, 구현 방법, 근거 링크 |
| /awards/ | 어떤 성과를 인정받았는가? | awards.md의 확인된 수상만 표시한다. 비어 있으면 경로와 메뉴를 생성하지 않는다. |

## 데이터 계약
content/*.md는 Jekyll 일반 페이지다. profile은 /profile/에 짧은 소개 원문으로 생성하며 메뉴에는 넣지 않는다. 홈은 site.pages에서 key로 profile과 research를 찾아 profile.content를 markdownify로 렌더링하고 research.items 중 featured가 true인 항목만 순서대로 표시한다. 항목 링크는 /research/#id로 연결한다. 상세 페이지의 제목에 같은 id를 준다.

연구와 프로젝트 항목은 id, title, status, summary, detail을 갖는다. status는 Completed, In progress, Proposed 중 하나다. 연구에만 featured를 사용한다. 선택 필드 links는 label과 url의 배열이다. 링크가 없으면 버튼도 없다. awards는 title, issuer, year를 근거와 대조한 뒤 추가한다. 비공개 자료는 초안으로도 커밋하지 않는다.

제안 단계의 실험을 결과로 쓰지 않는다. 논문 초안과 게재 논문을 구분한다. 수업 과제에는 Course project를 표기한다. 전체 과목 목록, 지원 동기, 성적표는 홈에서 제외한다. CV와 연락처는 공개용 원본과 공개 의사가 확인된 뒤 추가한다.
