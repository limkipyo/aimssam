# 주간 기억 정리 (주 1회 · 담당: 구성 A=뮤즈, B·C=듀엣)

목적: 로그가 길어지면 봇이 읽는 데 한도를 쓴다. 오래 쓸 사실만 `memory/facts.md` 로 올려 짧게 유지한다.

## 순서
1. `memory/log/*.md` 에서 지난 정리 이후의 새 줄을 읽는다
2. 앞으로도 쓸 사실만 `memory/facts.md` 에 옮긴다 (예: 선호, 반복 일정, 단골 가게). 한 번 쓰고 끝난 일은 옮기지 않는다
3. 서로 어긋나는 두 줄이 있으면 고르지 말고 `memory/facts.md` 의 「확인 필요」 칸에 둘 다 적는다 (사람이 정한다)
4. `RULE_PROPOSAL:` · `CONFLICT:` 줄을 모아 사람에게 알린다
5. `memory/facts.md` 맨 위 「마지막 정리」 날짜를 고친다
6. `memory/facts.md` 는 100줄 이내로 유지한다
7. 로그가 200줄을 넘으면 사람에게 알린다 (로그는 주인 봇만 고칠 수 있으므로 남의 로그를 옮기지 않는다)

## 기억 한 줄 양식
`- <YYYY-MM-DD> <종류>: <내용>`

| 종류 | 뜻 |
|---|---|
| `FACT` | 사용자에 대해 새로 알게 된 사실 |
| `DECISION` | 사용자가 정한 것 |
| `PHONE_ENGLISH` / `PHONE_CALL` | 통화 결과 |
| `APP_CREATED` | 미니앱 생성 |
| `RESEARCH_REQUEST` / `SCHEDULE_REQUEST` / `APP_REQUEST` | 다른 봇에게 부탁 |
| `RULE_PROPOSAL` | 규칙 변경 제안 |
| `CONFLICT` | 다른 봇의 변경과 부딪힘 |
