<!-- اتبع AGENTS.md: المشكلة أولًا، ولا تُعِد سرد الـdiff ولا تاريخ العمل. العنوان بصيغة Conventional Commit بالإنجليزية. -->

## المشكلة / Problem

Closes #NNN
<!-- سطر "Closes #NNN" لكل بلاغ يحلّه هذا التغيير بالكامل. استخدم "Closes BLOMPU/<repo>#NNN" لبلاغ في مستودع آخر. احذف السطر إذا كان الحل جزئيًا. -->
Related issue: #NNN
<!-- بلاغ مرتبط يبقى مفتوحًا، أو N/A. -->
Validation: none
<!-- حالات التحقق للإصدار 1.0 التي قد يمسّها التغيير، مثل: "#40 C2, #41 C1"، أو none. -->

Other platforms: Desktop N/A (reason); Android BLOMPU/BLOMPU-Android#NNN; Apple N/A (reason); Web BLOMPU/BLOMPU-WEB#NNN
<!-- مدخل واحد لكل تطبيق آخر: رابط بلاغ Parity أو طلب دمج، أو N/A مع السبب. انظر "Cross-platform parity" في AGENTS.md. احذف مدخل المستودع الحالي. -->

ملخص قصير بلغة بسيطة: ما الخطأ، ومن يتأثر به، وماذا يفعل هذا التغيير. التفاصيل بعده.

## الحل / Approach

ما الذي تغيّر، ولماذا بهذه الطريقة، وأي أجزاء ومستودعات يمسّها. اذكر البديل فقط إن كان المراجع سيسأل عنه.

## التحقق / Validation

سطر واحد لكل نوع فحص ونتيجته. اذكر أي فحص مطلوب لم يُشغَّل أو فشل.
<!-- لا تضع أسماء حسابات أو بريدًا أو رموزًا أو روابط خاصة أو مسارات محلية. -->

## الدليل / Evidence

| قبل / Before | بعد / After |
| ------------ | ----------- |
| | |

الجهاز والإصدار / Device and build:
<!-- مطلوب لأي تغيير يراه المستخدم: الواجهة، أو ما تعرضه الشاشة من عناصر وترتيبها وتفاصيلها، أو سلوك التشغيل.
صور قبل وبعد لنفس الشاشة ونفس البيانات، بالإنجليزية (LTR) والعربية (RTL)، على كل فئة جهاز يصلها التغيير: نافذة سطح المكتب، هاتف، جهاز لوحي، تلفاز. اذكر سبب تخطّي أي جهاز.
أضف تسجيلًا قصيرًا إذا كانت الحركة أو التوقيت أو تنقّل الريموت مهمًا. أخفِ أي بيانات خاصة.
إذا لم يتغير شيء مرئي: استبدل الجدول بالخطوات التي نفّذتها، والالتزام، ومقتطف من نتائج الاختبارات.
فحص Evidence لا ينجح حتى يُملأ هذا القسم، إلا إذا وضع المالك الوسم evidence-not-needed. -->

## المخاطر / Risks

ترحيل بيانات، توافق، أمان، تشغيل، أو أثر على الإصدار. أو: لا مخاطر معروفة.

## قائمة المراجعة / Checklist

- [ ] قرأت الـdiff كاملًا وأستطيع شرحه / I read and can explain the complete diff
- [ ] هذا الطلب يعالج أمرًا واحدًا / This pull request addresses one concern
- [ ] يلتزم بقرارات ADR، أو يضيف ADR جديدًا / Follows the ADRs, or adds a new one
- [ ] لا أسرار ولا رموز ولا بيانات حساب / No secrets, tokens or account data
- [ ] نصوص الواجهة الجديدة بالعربية والإنجليزية / New UI strings in Arabic and English
- [ ] لا صلاحية أو SDK أو رابط دفع أو تحديث ذاتي جديد في نسخ المتاجر، أو وُضع الوسم `store-review` / No new permission, SDK, payment link or self-update in store builds, or labelled `store-review`

## الإفصاح عن الذكاء الاصطناعي / AI Disclosure

- Harness: <!-- مثل: Claude Code (desktop app), claude-code-action, Codex CLI، أو none -->
- Model(s): <!-- المعرّف الدقيق، مثل: claude-opus-5-5، أو n/a -->
- Involvement: <!-- Fully AI-generated, human verified | AI-assisted | Human-written, AI-reviewed | No AI used -->
- Second-model review: <!-- النموذج الذي راجع، وما وجده، وكيف عولج. أو n/a -->
