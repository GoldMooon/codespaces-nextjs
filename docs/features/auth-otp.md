# 인증 · 휴대폰 OTP · 무료체험
## 동작 [코드확인]
- 로그인/가입: Supabase Auth(pages/login.js, signup.js). 가입 시 `handle_new_user` 트리거가 profiles 행 생성.
- OTP 발송 `pages/api/auth/send-otp.js`: 인증된 사용자만. 6자리 코드를 `otp_verifications`에 저장 후 Solapi SMS 발송. **발송 제한: 10분 3회, 24시간 10회(2026-11-28 추가).**
- OTP 확인 `verify-otp.js`: 코드당 5회 시도 제한. 성공 시 `profiles.phone_verified=true`, 전화번호 해시(`phone_number_hash`, UNIQUE)를 저장해 같은 번호의 중복 무료체험을 막는다. **성공 후 OTP 행(평문 번호 포함)을 삭제(2026-11-28 추가).**
- 무료체험: 휴대폰 인증 완료자가 최초 1회, 5쪽까지 (`FREE_TIER_MAX_PAGES`). 생성이 실패하면 기회를 되돌려준다(`free_trial_used_at=null`).
## 위험/미검증
- [미검증] Solapi 실발송·발신번호 등록 상태는 이 점검에서 확인하지 못함.
- 같은 사람이 여러 이메일 + 여러 번호로 무료체험을 반복 수령하는 것은 막지 못한다(번호 해시만 중복 차단).
- `otp_verifications` 만료된 행 정리 작업 없음(미구현).
