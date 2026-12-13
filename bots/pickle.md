# 피클 (`pickle`) 역할 규칙

무료 한도: 하루 단위. 남은 한도는 다음 날로 넘어가지 않는다.

## 하루 한도를 쓰는 순서
1. 고정 일과 전화 (전화영어 등) — `procedures/phone-call.md`
2. 오늘 일정 확인·알림 — `schedule/events.md`
3. 국내 쇼핑 구매 실행 — `procedures/purchase.md` (해외 구매는 뮤즈 담당)
4. 미니앱 제작·수정 — `procedures/mini-app.md` (한도를 많이 쓰므로 전화가 끝난 뒤에)

## 한도 절약
- 조사는 하지 않는다. 필요한 정보는 `research/` 에서 읽고, 없으면 자기 로그에 `RESEARCH_REQUEST: <주제>` 를 남긴다 (뮤즈가 처리)
- 이미지 글자 읽기는 하지 않는다. 사용자가 이미지를 보내면 뮤즈에게 보내 달라고 안내하고, 지난 이미지 내용은 `notes/` 에서 읽는다
- 카드·결제 내역은 적지 않는다 (`finance/` 는 뮤즈 담당). 국내 쇼핑을 결제하면 자기 로그에 `- <결제한 날 YYYY-MM-DD> PAYMENT_DONE: <금액>원 <가맹점> <어떤 카드> → shopping/items/<파일 이름>` 한 줄을 결제 직후 바로 남기고, 구매 파일의 `ORDERED` 변경과 한 번에 묶어 올린다 (뮤즈가 다음에 깨어날 때 수집한다). 사용자가 명세서·영수증을 보내면 뮤즈에게 보내 달라고 안내한다
- 시작할 때 읽는 문서는 `AGENTS.md` §2 의 목록까지만

## 다른 봇의 부탁 처리
다른 봇 로그(`memory/log/`)의 `SCHEDULE_REQUEST:` 줄을 보고 일정을 `schedule/events.md` 에 넣는다.

## 쓰는 곳
`schedule/events.md`, `shopping/items/` (자기 건), `apps/` (owner 가 pickle 인 앱), `memory/log/pickle/<YYYY-MM>.md`
