# MyTale (AI 동화책) — 작업 규칙
- 먼저 `docs/INDEX.md`만 읽고, 작업 대상 기능의 `docs/features/*.md` 한 개만 추가로 읽는다. 전체 문서를 한꺼번에 읽지 않는다.
- 기능을 바꾸면 해당 기능 문서의 "코드로 확인됨 / 미검증" 표시를 같이 갱신한다.
- 비밀값(API 키, 비밀번호, 전화번호)은 문서·코드·커밋에 절대 적지 않는다. 환경변수 이름만 적는다.
- SweetBook과 Polar는 둘이 함께 준비되기 전에는 Live로 전환하지 않는다 (`docs/project/open-issues.md` 참고).
- `main`에 푸시하면 Vercel 프로덕션에 자동 배포된다. 브랜치+PR로 작업한다.
