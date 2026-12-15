# bab-skills

Claude Code에서 쓰는 스킬 묶음이에요. 플러그인 하나(`bab`)로 묶어 두어서, 한 번 설치하면 스킬 31개가 같이 들어와요.

## 쓰는 법

### 1. claude.ai 계정에 추가하기 (추천: 클라우드 작업과 모든 프로젝트에 적용)

1. [claude.ai/customize/plugins](https://claude.ai/customize/plugins)를 열어요.
2. 마켓플레이스 추가에서 `bab-works/bab-skills`를 넣어요.
3. 목록에 나온 `bab` 플러그인을 추가하고, 새 작업을 시작하면 바로 쓰여요.

한 번만 해 두면 돼요. 새 프로젝트를 열 때마다 이 저장소를 연결할 필요는 없어요. (저장소를 프로젝트에 연결하는 것만으로는 스킬이 켜지지 않아요.)

### 2. 내 컴퓨터의 Claude Code에 설치하기

터미널이나 데스크톱 앱의 Claude Code 입력창에 아래 두 줄을 차례로 입력하세요. 이 컴퓨터에서 여는 모든 프로젝트에 적용돼요.

```
/plugin marketplace add bab-works/bab-skills
/plugin install bab@bab-skills
```

설치하면 스킬 이름 앞에 `bab:`이 붙어요. 예: `bab:hallmark`, `bab:ponytail`.

### 새 버전 받기

```
/plugin marketplace update bab-skills
```

## 스킬 추가하는 법

1. 스킬 폴더를 `plugins/bab/skills/` 아래에 원본 그대로 복사해요. LICENSE 파일도 같이요.
2. 아래 표에 원본 주소, 복사한 커밋, 라이선스를 적어요.
3. `plugins/bab/.claude-plugin/plugin.json`의 `version`을 올려요. 그래야 업데이트할 때 새 버전으로 받아져요.

## 들어 있는 스킬

원본에서 그대로 복사했어요. 고치지 말고, 새 버전이 필요하면 원본에서 다시 복사해요.

| 폴더 | 원본 (복사한 커밋) | 라이선스 |
|---|---|---|
| `frontend-design` | [anthropics/skills](https://github.com/anthropics/skills/tree/6e83444/skills/frontend-design) | Apache-2.0 |
| `ui-ux-pro-max` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/tree/9b553f6/.claude/skills/ui-ux-pro-max) (테스트 폴더 뺌) | MIT |
| `hallmark` | [Nutlope/hallmark](https://github.com/Nutlope/hallmark/tree/04977e1/skills/hallmark) | MIT |
| `emil-design-eng` | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/f2a50de/skills/emil-design-eng) | MIT |
| `web-design-guidelines` | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills/tree/5a37a63/skills/web-design-guidelines) | MIT |
| `unslop-anything` | [erkamyaman/unslop-anything](https://github.com/erkamyaman/unslop-anything/tree/88363dd/skills/unslop-anything) | MIT |
| `antialgorithm` | [mankidev/antialgorithm](https://github.com/mankidev/antialgorithm/tree/573a3f0) (SKILL.md, visuals.md, scripts만) | MIT |
| `unslop-ui` | [felipebasurto/unslop-ui](https://github.com/felipebasurto/unslop-ui/tree/78cf65d/skills/unslop-ui) | MIT |
| `gridlines` | [pritamux/gridlines](https://github.com/pritamux/gridlines/tree/ae39319/skills/gridlines) | MIT |
| `charles-*` (9개) | [LemonFace0309/charles-skills](https://github.com/LemonFace0309/charles-skills/tree/83b5195/skills/design) design 묶음 전체 (evals 폴더 뺌) | MIT |
| `taste-skill` (스킬 이름 `design-taste-frontend`) | [leonxlnx/taste-skill](https://github.com/leonxlnx/taste-skill/tree/952435f/skills/taste-skill) | MIT |
| `ponytail` | [dietrichgebert/ponytail](https://github.com/dietrichgebert/ponytail/tree/ebd8654) (계정에 올려 쓰던 SKILL.md 그대로) | MIT |
| 보안 점검 9개 (`penetration-testing-with-strix`, `web-app-penetration-testing`, `api-security-testing`, `application-security-testing`, `owasp-top-10-testing`, `find-security-vulnerabilities-in-code`, `fix-security-vulnerabilities-with-strix`, `ci-security-scanning-with-strix`, `managed-pentesting-with-strix`) | [usestrix/strix](https://github.com/usestrix/strix/tree/8215c77/skills) skills 폴더 전체 | Apache-2.0 |
| `find-skills` | [vercel-labs/skills](https://github.com/vercel-labs/skills/tree/71e158f/skills/find-skills) | MIT |
| `impeccable` (+ `agents/impeccable-*.md` 5개) | [pbakaus/impeccable](https://github.com/pbakaus/impeccable/tree/a5e8518/plugin) plugin 폴더의 skills·agents (hooks 뺌), NOTICE.md 같이 | Apache-2.0 |

LICENSE 파일이 원본 저장소 루트에만 있던 스킬은 그 파일을 폴더 안에 같이 복사했어요.

## 알아 둘 것

- `charles-store-screenshots`의 이미지 생성(`shots.py art`, `cutout`)은 `OPENAI_API_KEY`, `FAL_KEY`가 있어야 돌아가요. 키는 이 저장소에 넣지 않아요.
- `taste-skill`은 작업이 끝날 때 페이지를 검사하는 훅이 있어요. 이 스킬로 페이지를 만들 때만(`.taste-skill/build.json`이 있을 때) 검사하고, 아니면 그냥 넘어가요. Node가 있어야 해요.
- Strix 보안 점검 스킬은 Strix CLI(도커 + 내 LLM 키)나 app.strix.ai 계정이 있어야 실제 점검이 돌아가요. 내가 가진 앱·서버에만 써요.
- `find-skills`는 `npx skills` 명령으로 새 스킬을 찾아 줘요. 찾은 스킬은 바로 설치하지 말고 이 저장소에 원본 그대로 넣는 방식으로 추가해요.
- `impeccable`은 `/impeccable polish`, `/impeccable audit`처럼 하위 명령으로 써요. 처음 실행할 때 원본이 배포하는 엔진(`impeccable` 실행 파일)을 받아 체크섬을 확인한 뒤 써요. 원본 플러그인의 훅(편집할 때마다 자동 검사)은 모든 프로젝트에 걸리기 때문에 넣지 않았어요.
- 프로젝트에 자체 디자인 규칙(AGENTS.md 등)이 있으면 그 규칙이 이 스킬들보다 먼저예요.
