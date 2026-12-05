# bab-skills

Claude Code에서 쓰는 스킬 묶음이에요. 플러그인 하나(`bab`)로 묶어 두어서, 한 번 설치하면 스킬 19개가 같이 들어와요.

## 쓰는 법

### 1. 내 컴퓨터의 Claude Code에 설치하기 (모든 프로젝트에 적용)

Claude Code 입력창에 아래 두 줄을 차례로 입력하세요.

```
/plugin marketplace add bab-works/bab-skills
/plugin install bab@bab-skills
```

설치하면 스킬 이름 앞에 `bab:`이 붙어요. 예: `bab:hallmark`, `bab:ponytail`.

### 2. 프로젝트 저장소에 넣어 두기 (클라우드 작업에서도 자동으로)

새 프로젝트 저장소에 `.claude/settings.json` 파일을 만들고 아래 내용을 넣으세요. 그 저장소를 여는 Claude Code(클라우드 포함)가 이 플러그인을 알아서 설치해요.

```json
{
  "extraKnownMarketplaces": {
    "bab-skills": {
      "source": { "source": "github", "repo": "bab-works/bab-skills" }
    }
  },
  "enabledPlugins": {
    "bab@bab-skills": true
  }
}
```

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
| `ui-ux-pro-max` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/tree/eceaaca/.claude/skills/ui-ux-pro-max) (테스트 폴더 뺌) | MIT |
| `hallmark` | [Nutlope/hallmark](https://github.com/Nutlope/hallmark/tree/04977e1/skills/hallmark) | MIT |
| `emil-design-eng` | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/f2a50de/skills/emil-design-eng) | MIT |
| `web-design-guidelines` | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills/tree/5a37a63/skills/web-design-guidelines) | MIT |
| `unslop-anything` | [erkamyaman/unslop-anything](https://github.com/erkamyaman/unslop-anything/tree/2855055/skills/unslop-anything) | MIT |
| `antialgorithm` | [mankidev/antialgorithm](https://github.com/mankidev/antialgorithm/tree/573a3f0) (SKILL.md, visuals.md, scripts만) | MIT |
| `unslop-ui` | [felipebasurto/unslop-ui](https://github.com/felipebasurto/unslop-ui/tree/78cf65d/skills/unslop-ui) | MIT |
| `gridlines` | [pritamux/gridlines](https://github.com/pritamux/gridlines/tree/ae39319/skills/gridlines) | MIT |
| `charles-*` (8개) | [LemonFace0309/charles-skills](https://github.com/LemonFace0309/charles-skills/tree/6f9071b/skills/design) design 묶음 전체 (evals 폴더 뺌) | MIT |
| `taste-skill` (스킬 이름 `design-taste-frontend`) | [leonxlnx/taste-skill](https://github.com/leonxlnx/taste-skill/tree/952435f/skills/taste-skill) | MIT |
| `ponytail` | [dietrichgebert/ponytail](https://github.com/dietrichgebert/ponytail/tree/ebd8654) (계정에 올려 쓰던 SKILL.md 그대로) | MIT |

LICENSE 파일이 원본 저장소 루트에만 있던 스킬은 그 파일을 폴더 안에 같이 복사했어요.

## 알아 둘 것

- `charles-store-screenshots`의 이미지 생성(`shots.py art`, `cutout`)은 `OPENAI_API_KEY`, `FAL_KEY`가 있어야 돌아가요. 키는 이 저장소에 넣지 않아요.
- `taste-skill`은 작업이 끝날 때 페이지를 검사하는 훅이 있어요. 이 스킬로 페이지를 만들 때만(`.taste-skill/build.json`이 있을 때) 검사하고, 아니면 그냥 넘어가요. Node가 있어야 해요.
- 프로젝트에 자체 디자인 규칙(AGENTS.md 등)이 있으면 그 규칙이 이 스킬들보다 먼저예요.
