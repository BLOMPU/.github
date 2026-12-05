# دليل تجهيز منظمة BLOMPU على GitHub

هذا الدليل يحوّل الملفات المجهّزة محليًا إلى نظام إدارة يعمل فعليًا. نفّذ الخطوات بالترتيب.

## ما الذي جُهّز؟

| المكان | المحتوى |
|---|---|
| `_blompu-repos/.github/` (مستودع جديد) | قوالب البلاغات (خطأ، ميزة، مهمة، تحقق 1.0)، قالب Pull Request، قواعد المساهمة، سياسة الأمان، صفحة المنظمة، الوسوم |
| `.github/.github/workflows/` | ثلاث Workflows مركزية تستدعيها كل المستودعات: Claude، ومراجعة Claude العدائية، وفحص Evidence |
| كل مستودع منصة | `AGENTS.md` (تعليمات كل الوكلاء)، و`CLAUDE.md` (يشير إليه)، و`.github/workflows/` (ملفات صغيرة تستدعي الـWorkflows المركزية) |
| `BLOMPU-Desktop` فقط | `.github/workflows/ci.yml`: اختبارات وبناء على Windows |

> قوالب البلاغات وقالب Pull Request في مستودع `.github` تُطبَّق تلقائيًا على كل مستودع لا يملك قوالبه الخاصة. وكل Actions مثبّتة على بصمة الإصدار (SHA)، لا على رقمه، للحماية من اختراق سلسلة التوريد.
>
> الـWorkflows المركزية تُستدعى أيضًا ببصمة commit من `main` في هذا المستودع، لا بـ`@main`. فلا يصل تغيير هنا إلى المستودعات الأخرى إلا بطلب دمج فيها. بعد دمج أي تغيير في `.github/workflows/reusable-*.yml`، افتح في كل مستودع طلبًا يحدّث البصمة في `.github/workflows/` (وفي `workflow-templates/` هنا).

---

## الخطوة 1: أنشئ مستودع `.github` على GitHub

1. افتح https://github.com/organizations/BLOMPU/repositories/new
2. الاسم: `.github`، والظهور: **Public**. هذا شرط لظهور صفحة المنظمة والقوالب، ولتتمكن باقي المستودعات من استدعاء الـWorkflows المركزية.
3. لا تضف README ولا ‎.gitignore.
4. ثم ادفع الملفات:

```powershell
cd C:\app\_blompu-repos\.github
git add -A
git commit -m "chore: add org-wide templates, labels and reusable workflows"
git remote add origin https://github.com/BLOMPU/.github.git
git push -u origin main
```

## الخطوة 2: ثبّت GitHub CLI وطبّق الوسوم

```powershell
winget install GitHub.cli
```

```powershell
gh auth login
```

```powershell
C:\app\_blompu-repos\.github\scripts\sync-labels.ps1
```

## الخطوة 3: اربط Claude بالمنظمة

1. ثبّت تطبيق Claude على المنظمة: https://github.com/apps/claude ← **Install** ← اختر **BLOMPU** ← كل المستودعات.
2. في الطرفية على جهازك أنشئ رمز اشتراك Claude (يستخدم خطتك الحالية بدل الدفع لكل استخدام عبر API):

```powershell
claude setup-token
```

3. أضف الرمز سرًّا على مستوى المنظمة: **BLOMPU ← Settings ← Secrets and variables ← Actions ← New organization secret**
   - الاسم: `CLAUDE_CODE_OAUTH_TOKEN`
   - Repository access: **All repositories**

> لا تلصق الرمز في أي ملف أو بلاغ أو محادثة.

## الخطوة 4: ادفع ملفات كل مستودع

كل مستودع منصة فيه ملفات جديدة غير محفوظة (`AGENTS.md` و`CLAUDE.md` و`.github/workflows/`). أدخلها عبر Pull Request:

```powershell
cd C:\app\_blompu-repos\BLOMPU-Android
git switch -c chore/project-setup
git add AGENTS.md CLAUDE.md .github
git commit -m "chore: add AGENTS.md and shared workflows"
git push -u origin chore/project-setup
```

كرر ذلك لـ `BLOMPU-Apple` و`BLOMPU-WEB` و`BLOMPU`. في `BLOMPU-Desktop` ابدأ الفرع من `main` وليس من `feat/arabic-rtl`:

```powershell
cd C:\app\_blompu-repos\BLOMPU-Desktop
git stash push --include-untracked -m setup -- AGENTS.md CLAUDE.md .github
git switch main
git switch -c chore/project-setup
git stash pop
git add AGENTS.md CLAUDE.md .github
git commit -m "chore: add AGENTS.md, CI and shared workflows"
git push -u origin chore/project-setup
```

ثم افتح Pull Request لكل فرع. ضع على هذه الطلبات الأولى الوسم `evidence-not-needed`، لأنها لا تغيّر شيئًا يراه المستخدم.

## الخطوة 5: احمِ فرع `main` (Rulesets)

**BLOMPU ← Settings ← Repository ← Rulesets ← New branch ruleset**

- الاسم: `protect-main`، Enforcement: **Active**
- Target repositories: **All repositories**، Target branches: **Default branch**
- فعّل:
  - **Restrict deletions**
  - **Block force pushes**
  - **Require a pull request before merging** ← Required approvals: **1**
  - **Require status checks to pass** ← أضف (بعد أول تشغيل لكل منها):
    - `evidence / Evidence`
    - `Test and build (Windows)` ← خاص بـDesktop، فأنشئ له ruleset ثانيًا يستهدف `BLOMPU-Desktop` فقط

بهذا لا يدخل أي كود، كتبه الذكاء الاصطناعي أو إنسان، إلا بعد نجاح الاختبارات ووجود الدليل وموافقتك.

## الخطوة 6: مراجع ثانٍ بنموذج مختلف

النموذج الذي كتب الكود لا يكفي وحده لمراجعته. اختر واحدًا على الأقل:

- **Codex** (من OpenAI): https://chatgpt.com/codex ← Settings ← Code review ← فعّله لمستودعات BLOMPU.
- **CodeRabbit**: https://coderabbit.ai ← سجّل بحساب GitHub ← ثبّته على BLOMPU.

ثم رُد على كل ملاحظة في Pull Request: أصلحها، أو اكتب سبب رفضها. يمكنك أيضًا أن تكتب `@claude تحقّق من ملاحظات Codex وأصلح الصحيح منها`.

## الخطوة 7: لوحتان للمتابعة (GitHub Projects)

**لوحة العمل اليومي**

1. **BLOMPU ← Projects ← New project ← Board**، والاسم `BLOMPU Roadmap`.
2. الحقول:
   - `Platform`: Windows, macOS, Linux, Android, Android TV, iOS, tvOS, Web, Tizen, webOS
   - `Priority`: P0, P1, P2, P3
   - `Iteration`: كل أسبوعين
   - `Size`: S, M, L
3. الأعمدة: `Triage` ← `Ready for AI` ← `In progress` ← `In review` ← `Done`
4. من **Workflows** فعّل: **Auto-add to project** (`is:issue,pr is:open -label:validation`)، و**Item closed** ← Done، و**Pull request merged** ← Done.
5. العروض: **Roadmap** حسب `Iteration`، و**Table** مجمّعة حسب `Platform`، و**Bugs** بالفلتر `label:type:bug` ومرتّبة حسب `Priority`.

**لوحة التحقق للإصدار 1.0**

1. مشروع ثانٍ باسم `BLOMPU v1.0 Validation`، من نوع **Table**.
2. **Auto-add** بالفلتر `label:validation`.
3. أنشئ بلاغًا بقالب «مهمة تحقق 1.0» لكل ميزة على كل منصة، مثل: `Continue watching — Windows`.
4. أنت أو المختبرون تجرّبون الحالات C1، C2… وتسجلون النتيجة والإصدار. الوكلاء ممنوعون من تعديل هذه البلاغات، ويجب أن يذكر كل طلب دمج الحالات التي قد يمسّها.

## الخطوة 8: مراقبة الأعطال (Sentry)

1. أنشئ حسابًا على https://sentry.io ومشروعًا لكل منصة (أولها **Electron**).
2. **Settings ← Integrations ← GitHub** ← اربط منظمة BLOMPU.
3. أضف قاعدة تنبيه: «عطل جديد» يفتح Issue في المستودع المناسب بالوسم `type:bug`.
4. التزم بـADR-013: لا ترسل بيانات الحساب أو الرموز أو روابط المصادر، واحذفها في `beforeSend`.

> إضافة Sentry إلى كود التطبيق مهمة برمجية منفصلة، فافتح لها بلاغًا بقالب «مهمة تنفيذ».

## الخطوة 9: النقاشات والأمان

- **Discussions:** فعّلها على مستودع `BLOMPU` من **Settings ← Features**.
- **Security:** في كل مستودع ← Settings ← Code security ← فعّل **Private vulnerability reporting** و**Dependabot alerts** و**Secret scanning**.

---

## الاستخدام اليومي

```text
1. بلاغ جديد يصل             ← status:needs-triage
2. تفرزه                     ← المنصة + الأولوية + area
3. تكتب مواصفة               ← قالب «مهمة تنفيذ» (+ accepted للميزات)
4. تضع status:ready-for-ai   ← وتعلّق: @claude نفّذ هذه المهمة وافتح Pull Request
5. Claude يفتح Pull Request    ← ويفتح بلاغات Parity في المستودعات الأخرى
6. تعمل الفحوصات تلقائيًا      ← CI + Evidence + مراجعة Claude + مراجعة النموذج الثاني
7. تراجع وتجرّب               ← Approve ثم Merge
```

**أوامر مفيدة في التعليقات:**

- `@claude نفّذ هذه المهمة وافتح Pull Request`
- `@claude اشرح سبب هذا الخطأ دون تعديل الكود`
- `@claude قسّم هذه المهمة إلى مهام أصغر بقالب المهمة`
- `@claude أصلح ملاحظات المراجعة، وردّ بسبب مكتوب على ما ترفضه`
- `@claude أضف صور الدليل المطلوبة أو اشرح خطوات التحقق في قسم Evidence`

**متابعة أسبوعية:** نسبة إنجاز كل Milestone، وعدد بلاغات P0 وP1 المفتوحة، وحالات التحقق الناجحة في لوحة 1.0، ونسبة الجلسات بلا أعطال في Sentry.
