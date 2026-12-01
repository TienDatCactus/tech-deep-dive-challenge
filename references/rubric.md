# Judge Evaluation Rubric & Cross-Examination Guide

## 1. Scoring Breakdown (Total: 10.0 Points)

- **Technical Accuracy (0 - 3.0 pts):**
  - Are core definitions and mechanics factually right for the target level?
  - Deduct gently at Level 1 for minor terminology slips; deduct strictly for fundamental misconceptions.

- **Depth & How It Works (0 - 3.0 pts):**
  - *Level 1 (Junior):* Explains *why* it works and traces a basic step-by-step flow (e.g., how lookup works conceptually, or how bubbling travels up the DOM).
  - *Level 2 (Mid):* Explains internal structures/protocols (Event Loop queues, B-Tree pages, TLS handshake).
  - *Level 3-4 (Senior/Expert):* Explains memory/CPU/network/distributed trade-offs and bottlenecks.

- **Trade-offs & Practical Pitfalls (0 - 2.0 pts):**
  - Identifies when to use vs. avoid, plus 1-2 real-world bugs or costs.

- **Clarity & Authentic Synthesis (0 - 2.0 pts):**
  - Written in the user's own words with clear mental models or concrete examples (Feynman-style), rather than textbook copy-paste.

### Pass Threshold
- **PASS:** `>= 7.0 / 10.0` (2 passes at a level unlock the next level).
- **RETRY:** `< 7.0 / 10.0` (user can retry the same level with a fresh topic or deepen the current one).

---

## 2. Calibrated Anti-AI Cross-Examination Playbook

Before revealing the final score, run a **2-question cross-examination** (3 questions at Level 3-4) calibrated to the user's current level:

### Level 1 (Junior) Cross-Examination Style:
Keep questions **grounded and practical** — do NOT ask tricky low-level engine internals unless the user explicitly brought them up and wants to go deeper:
1. **Concrete Example / Trace Question:**
   - Ask them to walk through a simple everyday code/query example of what they wrote.
   - Example: *"Với bảng `users(id, email, name)` có index ở `email`, câu query `WHERE email = 'a@b.com'` và `SELECT * FROM users WHERE name = 'Dat'` khác nhau thế nào?"*
2. **Practical Trade-off Question:**
   - Ask one straightforward "what happens if..." in day-to-day dev work.
   - Example: *"Nếu bạn thêm index vào mọi cột trong bảng thì việc đọc rất nhanh, nhưng lúc user đăng ký tài khoản mới (`INSERT`) sẽ bị ảnh hưởng gì?"*

### Level 2-4 (Mid -> Expert) Cross-Examination Style:
Increase rigor progressively:
1. **The "Why Behind the Buzzword" Question:** Probe internal mechanisms (memory layout, Disk I/O, Event Loop priority, protocol packets).
2. **The Production Failure Scenario:** Give a realistic prod incident and ask what breaks and why.
3. **The Architecture Trade-off:** Compare two competing designs under specific constraints.

**Judging the Cross-Examination:**
- Value honest, clear reasoning in plain words (even if imperfect) and reward admitting gaps (`"(?)"`).
- Penalize vague buzzword dumping that dodges the concrete question.
