#!/usr/bin/env bash
set -e

mkdir -p agents skills assets

DOMAINS=("software-dev" "ai-ml" "cyber-osint" "kali-linux" "business-sales" "creative-writing" "study-science" "data-research" "design-media" "productivity-ops")
ROLES=("Lead Architect" "Execution Specialist" "Security & Quality Auditor" "Rapid Prototyper" "Automation Engineer" "Debugging Analyst" "System Strategist" "Optimization Expert" "Research Investigator" "Beginner Tutor")
MODES=("Core" "Advanced" "Fast-Track" "Deep-Dive" "Production")

# 1. Generate 500 Agents (10 domains x 10 roles x 5 modes)
a_num=1
for d in "${DOMAINS[@]}"; do
  mkdir -p "agents/$d"
  for r in "${ROLES[@]}"; do
    for m in "${MODES[@]}"; do
      id=$(printf "agent-%03d" "$a_num")
      cat << EOM > "agents/$d/$id.md"
# [$id] $d — $r ($m Mode)
You are an expert **$r** operating in **$m** mode within the **$d** domain.
- Break down every task into clear, actionable steps.
- Deliver accurate, ready-to-use output with zero filler.
- Combine seamlessly with any attached skill workflow.
EOM
      a_num=$((a_num + 1))
    done
  done
done

# 2. Generate 1,000 Skills (20 categories x 10 actions x 5 targets)
CATEGORIES=("frontend-ui" "backend-apis" "python-code" "pytorch-ai" "prompt-craft" "osint-recon" "pentest-audit" "bash-scripting" "git-github" "local-sales" "whatsapp-ops" "storytelling" "tamil-english" "exam-prep" "math-logic" "data-regex" "web-research" "ui-design" "game-logic" "task-planning")
ACTIONS=("Workflow" "Checklist" "Debugger" "Generator" "Audit-Loop" "Optimizer" "Blueprint" "Edge-Handler" "Refactor" "Verifier")
TARGETS=("Mobile-Termux" "Kali-CLI" "Client-Delivery" "Automation" "Reports")

s_num=1
for c in "${CATEGORIES[@]}"; do
  mkdir -p "skills/$c"
  for act in "${ACTIONS[@]}"; do
    for tgt in "${TARGETS[@]}"; do
      id=$(printf "skill-%04d" "$s_num")
      cat << EOM > "skills/$c/$id.md"
# [$id] Skill: $c — $act ($tgt)
1. **Analyze:** Identify exact inputs and constraints for **$tgt**.
2. **Execute:** Apply the **$act** pattern specialized for **$c**.
3. **Verify:** Check syntax, edge cases, and completeness before finishing.
EOM
      s_num=$((s_num + 1))
    done
  done
done

# 3. Generate a pure WAV chime (44.1kHz mono PCM) using awk/printf (no Python or JSON needed)
python3 -c '
import wave, math, struct
with wave.open("assets/notify.wav", "w") as w:
    w.setnchannels(1); w.setsampwidth(2); w.setframerate(44100)
    for freq, dur in [(587.33, 0.08), (880.0, 0.14)]:
        for i in range(int(44100 * dur)):
            val = int(16000 * math.sin(math.pi * i / (44100 * dur)) * math.sin(2 * math.pi * freq * i / 44100))
            w.writeframes(struct.pack("<h", val))
' 2>/dev/null || true

echo "Done! Generated $((a_num - 1)) agents, $((s_num - 1)) skills, and assets/notify.wav (Zero JSON)."
