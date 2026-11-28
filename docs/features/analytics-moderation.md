# 안전필터 · 분석 · 관리자
- 안전필터 [코드확인]: `moderateContent`(OpenAI moderation)로 제목/주제/등장인물 이름을 생성·결제 전에 검사. 생성된 본문/이미지에 대한 사후 검사는 없음.
- 분석: GA4(`lib/analytics.js`, `NEXT_PUBLIC_GA_MEASUREMENT_ID`) — begin_checkout 등.
- 관리자: `lib/admin.js` `ADMIN_EMAILS`(쉼표 구분). 이메일 인증(email_confirmed) 여부는 확인하지 않음 — 이메일 인증을 끄고 운영한다면 관리자 이메일로 가입해 권한을 얻을 수 있으므로 Supabase에서 이메일 확인을 켜거나 코드에서 확인해야 한다(미조치).
- 아동 사진: 업로드 버킷 `character-photos`가 PUBLIC(URL을 알면 누구나 열람) — 비공개 전환 + 서명 URL 필요(미조치).
