# DB (Supabase Postgres) — 정의: supabase-schema.sql
테이블: profiles, books, payments, subscriptions, physical_orders, image_generation_jobs, pending_book_orders, otp_verifications. 전 테이블 RLS 활성.
## 쓰기 규칙 (2026-11-28 변경)
- 브라우저(anon/authenticated)는 profiles·books를 SELECT만 한다. 모든 쓰기는 서버 API(service role).
- 이유: 이전에는 profiles에 컬럼 제한 없는 UPDATE 정책이 있어 사용자가 `is_premium`·`free_trial_used_at`·`phone_verified`를 직접 바꿀 수 있었다.
- 적용: `db/migrations/2026-11-28_lock_client_writes.sql`을 Supabase SQL Editor에서 실행(**아직 운영 DB에 적용되지 않음**). 롤백 방법은 파일 하단.
## 관계 요약
auth.users 1─1 profiles / 1─N books / 1─N payments / 1─1 subscriptions(user_id unique) / 1─N physical_orders(book_id→books) / books 1─N image_generation_jobs / users 1─N pending_book_orders(book_id→books) / users 1─N otp_verifications.
## 주의
- Storage 버킷 `character-photos` PUBLIC.
- 운영 Supabase 프로젝트가 일시중지 상태일 수 있음(2026-11-28 확인: paused). 복구는 사용자 승인 필요.
