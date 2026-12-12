# PK_War — Skills Registry

Audited against actual runtime directories on `2026-12-12`:
- Workspace: `d:\Coding_Design\Code\GameDev\GM 2.0\PK_War\.agents\skills\`
- Global: `C:\Users\PREDATOR\.gemini\config\skills\`, `C:\Users\PREDATOR\.agents\skills\`
- Plugins: `C:\Users\PREDATOR\.gemini\config\plugins\`
- Built-in: `C:\Users\PREDATOR\.gemini\antigravity\builtin\skills\`
- MCP Servers available: `pixellab`, `stitch`, `gemini-api_gemini-api-docs`

---

## Classification by Project Phase

### A. Required for the Current Project
| Capability | Skill | Source | Status | Intended Usage | Dependencies |
| :--- | :--- | :--- | :--- | :--- | :--- |
| GameMaker / GML | `gamemaker-gml` | Workspace (`.agents/skills/gamemaker-gml/SKILL.md`) | `AVAILABLE_AND_READ` | GML conventions, `.yy`/`.yyp` editing, collision, camera, audio patterns for `PK_War`. | GameMaker 2024.14 project |
| Game Development / Design | `topdown-game-design-ai` | Workspace (`.agents/skills/topdown-game-design-ai/SKILL.md`) | `AVAILABLE_AND_READ` | Top-down movement, weapon feel, material impacts, enemy FSM, perception, pathfinding. | `gamemaker-gml` |
| Documentation & QA | `game-docs-and-qa` | Workspace (`.agents/skills/game-docs-and-qa/SKILL.md`) | `AVAILABLE_AND_READ` | GDD, technical specs, roadmap, and gameplay regression QA checklist. | None |
| Software Architecture | `ponytail` | Plugin (`~/.gemini/config/plugins/ponytail/skills/ponytail/SKILL.md`) | `AVAILABLE_AND_READ` | Keep solo-indie code minimal, avoid bloat and over-engineering. | None |
| Testing & Debugging | `systematic-debugging` | Plugin (`~/.gemini/config/plugins/superpowers/skills/systematic-debugging/SKILL.md`) | `AVAILABLE_AND_READ` | Root-cause investigation before fixing runtime/gameplay bugs. | Reproducible test case |
| Verification | `verification-before-completion` | Plugin (`~/.gemini/config/plugins/superpowers/skills/verification-before-completion/SKILL.md`) | `AVAILABLE_AND_READ` | Enforce fresh evidence before marking any task complete. | Verification command / runtime check |
| Antigravity Setup | `agy-customizations` | Built-in (`~/.gemini/antigravity/builtin/skills/agy-customizations/SKILL.md`) | `AVAILABLE_AND_READ` | Reference for `.agents/` customization hierarchy and progressive disclosure. | None |
| Planning | `writing-plans` | Plugin (`~/.gemini/config/plugins/superpowers/skills/writing-plans/SKILL.md`) | `AVAILABLE_NOT_READ` | Structured multi-step implementation plans when entering larger milestones (M2+). | None |
| TDD | `test-driven-development` | Plugin (`~/.gemini/config/plugins/superpowers/skills/test-driven-development/SKILL.md`) | `AVAILABLE_NOT_READ` | Red-green verification workflow for testable script logic. | Automated/harness check |

### B. Required for Specific Gameplay Milestones (M1–M5)
| Capability | Skill | Source | Status | Intended Usage | Dependencies |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Game AI & Combat Design | `topdown-game-design-ai` | Workspace (`.agents/skills/topdown-game-design-ai/SKILL.md`) | `AVAILABLE_AND_READ` | M1 perception/noise/FSM, M4 encounter tuning, M5 companion AI patterns. | `gamemaker-gml` |
| Gameplay Programming | `gamemaker-gml` | Workspace (`.agents/skills/gamemaker-gml/SKILL.md`) | `AVAILABLE_AND_READ` | M1–M5 GML implementation of player, weapons, AI, inventory, save/load. | GameMaker runtime |
| Game UI/UX | `ui-ux-pro-max` | Global (`~/.gemini/config/skills/ui-ux-pro-max/SKILL.md`) | `PARTIALLY_AVAILABLE` *(Web/app focused; read)* | Visual hierarchy, contrast, readability guidance; lacks GameMaker Draw GUI / game HUD specifics. | Python 3 (for optional search script) |

### C. Required for Later Production (M3–M6+)
| Capability | Skill | Source | Status | Intended Usage | Dependencies |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Pixel Art Pipeline | `unified-2d-art-pipeline` | Global (`~/.gemini/config/skills/unified-2d-art-pipeline/SKILL.md`) | `AVAILABLE_AND_READ` | Orchestrating cohesive style contract, palette, pixel density across PixelLab, Forge, and PixelFX. | PixelLab MCP / Forge / PixelFX |
| Sprite Generation | `generate2dsprite` | Plugin (`~/.gemini/config/plugins/agent-sprite-forge/skills/generate2dsprite/SKILL.md`) | `AVAILABLE_NOT_READ` | Creating missing sprites (e.g., Assault Rifle, additional Cold War props) in later milestones. | `generate2dmedia` route / API key |
| Sprite Animation | `video2dsprite` | Plugin (`~/.gemini/config/plugins/agent-sprite-forge/skills/video2dsprite/SKILL.md`) | `AVAILABLE_NOT_READ` | Video-to-sprite character animation if needed later. | Video route / xAI or Grok CLI |
| Tileset & Map Design | `generate2dmap` | Plugin (`~/.gemini/config/plugins/agent-sprite-forge/skills/generate2dmap/SKILL.md`) | `AVAILABLE_NOT_READ` | Top-down map planning, collision & reachability checks for expanded zones. | `generate2dmedia` |
| Pixel VFX | `pixelfx` | Global (`~/.gemini/config/skills/pixelfx/SKILL.md`) | `AVAILABLE_NOT_READ` | Muzzle flashes, blood/impact sparks, shell/explosion VFX spritesheets. | Node.js |
| Game Audio / SFX | *(None dedicated; PixelLab MCP has `create_sound_effect`/`create_music`)* | MCP `pixellab` | `PARTIALLY_AVAILABLE` | Generating additional SFX/music; mixing & spatial audio rules covered in `gamemaker-gml`. | PixelLab MCP |
| Shader & Lighting Effects | *(None installed)* | — | `NOT_AVAILABLE` | Dynamic flashlight (`s_flashlight_mask`) & Cold War night/fog shaders in M6+. Use official GameMaker GLSL ES docs when needed. | GameMaker Shader docs |
| Performance Optimization | *(None dedicated)* | — | `NOT_YET_REQUIRED` | Texture page batching, instance culling, `mp_grid` budgeting once maps scale in M4+. | GameMaker Profiler |

---

## Gaps & Notes
- **Missing Capabilities:** No dedicated Skill for **GameMaker Shaders/Lighting** or **Game-specific HUD/Inventory UX**. Not required for M1; official GameMaker documentation + existing `gamemaker-gml` skill are sufficient for M1.
- **No new Skills or Plugins were installed or created during this Foundation Audit** (the 3 workspace skills already existed prior to this phase).
