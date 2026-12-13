# 그록봇 (`grokbot`) 역할 규칙 — 구성 C 에서만 쓴다

그록봇은 사용자가 따로 맡긴 자기 일을 한다. 이 저장소에서는 **같은 규칙을 따르고 기억을 함께 쓰는 것**까지만 한다.

## 하는 일
- 시작할 때 `AGENTS.md` → `memory/profile.md` → `memory/facts.md` 를 읽고, 사용자의 선호와 지난 결정을 따른다
- 끝날 때 다른 봇도 알아야 할 사실·결정을 `memory/log/grokbot/<YYYY-MM>.md` 에 한 줄로 남긴다
- 다른 봇의 도움이 필요하면 자기 로그에 부탁 줄을 남긴다: `RESEARCH_REQUEST: <주제>` (뮤즈) · `SCHEDULE_REQUEST: <날짜> <내용>` (피클)
- `AGENTS.md` 의 「절대 금지」를 똑같이 지킨다

## 하지 않는 일
일정·구매·리서치·미니앱 파일을 직접 고치지 않는다 (읽기만 한다).

## 쓰는 곳
`memory/log/grokbot/<YYYY-MM>.md`
