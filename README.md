# bab-skills

Claude Code에서 쓰는 스킬 묶음이에요. 플러그인 하나(`bab`)로 묶어 두어서, 한 번 설치하면 스킬 7개가 같이 들어와요.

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

설치하면 스킬 이름 앞에 `bab:`이 붙어요. 예: `bab:ui-ux-pro-max`, `bab:ponytail`.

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
| `ui-ux-pro-max` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/tree/9b553f6/.claude/skills/ui-ux-pro-max) (테스트 폴더 뺌) | MIT |
| `unslop-anything` | [erkamyaman/unslop-anything](https://github.com/erkamyaman/unslop-anything/tree/88363dd/skills/unslop-anything) | MIT |
| `antialgorithm` | [mankidev/antialgorithm](https://github.com/mankidev/antialgorithm/tree/573a3f0) (SKILL.md, visuals.md, scripts만) | MIT |
| `charles-color-analysis`, `charles-create-graphics` | [LemonFace0309/charles-skills](https://github.com/LemonFace0309/charles-skills/tree/83b5195/skills/design) design 묶음 중 2개 (evals 폴더 뺌) | MIT |
| `ponytail` | [dietrichgebert/ponytail](https://github.com/dietrichgebert/ponytail/tree/ebd8654) (계정에 올려 쓰던 SKILL.md 그대로) | MIT |
| `find-skills` | [vercel-labs/skills](https://github.com/vercel-labs/skills/tree/71e158f/skills/find-skills) | MIT |

LICENSE 파일이 원본 저장소 루트에만 있던 스킬은 그 파일을 폴더 안에 같이 복사했어요.

## 알아 둘 것

- v2.0.0에서 겹치거나 쓰지 않는 스킬 23개(디자인 14개, Strix 보안 점검 9개)를 뺐어요. 다시 필요하면 git 기록(v1.1.1)에서 되살릴 수 있어요.
- `find-skills`는 `npx skills` 명령으로 새 스킬을 찾아 줘요. 찾은 스킬은 바로 설치하지 말고 이 저장소에 원본 그대로 넣는 방식으로 추가해요.
- 프로젝트에 자체 디자인 규칙(AGENTS.md 등)이 있으면 그 규칙이 이 스킬들보다 먼저예요.
