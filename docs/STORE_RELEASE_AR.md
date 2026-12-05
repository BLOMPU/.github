# بناء BLOMPU ونشره في المتاجر دون رفض

هذا الدليل مأخوذ من مشروع [Plezy](https://github.com/edde746/plezy). Plezy مشغّل وسائط مفتوح المصدر، منشور على App Store وGoogle Play وAmazon Appstore وMicrosoft Store، ومعه نسخ GitHub للتثبيت المباشر. **Plezy مرخّص بـGPL-3.0**: ننقل منه الأفكار فقط، ولا ننسخ أي سطر من كوده إلى مستودعات BLOMPU.

> لا يوجد إعداد يضمن القبول في المتاجر. هذا الدليل يزيل الأسباب التقنية والإجرائية المعروفة للرفض، ويحدد بوضوح الخطر الذي يبقى.

---

## 1. الخطر الأكبر: مصدر المحتوى

يتصل Plezy بخادم المستخدم الخاص (Plex/Jellyfin/Emby) ولا يقدّم أي محتوى من عنده. هذا ما يجعل مراجعة المتجر تراه «مشغّلًا» لا «مصدر محتوى».

BLOMPU اليوم عميل Stremio يعرض ما تجلبه add-ons المستخدم (ADR-017). **الاتجاه المخطط** (ADR-023، لم يُعتمد بعد) يحوّله إلى مشغّل متعدد المزوّدين: خادم المستخدم الخاص (Jellyfin وEmby وPlex) أو حسابه في Stremio. بعد اعتماده يصبح BLOMPU في موقع Plezy نفسه. إلى ذلك الحين تبقى القواعد التالية صالحة للحالتين.

المراجِع في Apple وGoogle يحكم على ما يراه في التطبيق، لا على ما يكتبه الوصف. أشهر أسباب الرفض لهذا النوع من التطبيقات هي:

- Apple: الإرشادات **5.2.2** (محتوى طرف ثالث دون تصريح)، و**5.2.3** (تنزيل الصوت والفيديو)، و**4.1** (تقليد تطبيق أو علامة أخرى).
- Google Play: سياسة **Intellectual Property** وسياسة **Unauthorized use of copyrighted content**.

**قواعد نسخة المتجر:**

1. لا تُثبَّت مسبقًا أي add-on مصادر، ولا تقترح النسخة add-ons مصادر، ولا تعرض كتالوج add-ons مجتمعية ولا روابط إليها. يرى المستخدم فقط ما ربطه بنفسه: مكتبة خادمه، أو الإضافات التي ثبّتها في حسابه.
2. لا يظهر اسم Stremio ولا Plex ولا Jellyfin ولا Emby، ولا شعار أي منها، في اسم التطبيق ولا أيقونته ولا لقطات المتجر. يجوز أن يذكر الوصف التوافق، مثل «يعمل مع Jellyfin» أو «يعمل مع حساب Stremio»، وفق إرشادات علامة كل منها.
3. لا تنزيل للفيديو إلى الجهاز ولا تشغيل P2P/تورنت في نسخ Apple، إلا بعد ADR يدرس الإرشاد 5.2.3.
4. **حساب للمراجِع:** خادم Jellyfin تجريبي للمشروع فيه عينات من الملكية العامة فقط، مثل Big Buck Bunny وSintel، بالطريقة التي يتبعها Plezy (`.maestro/jellyfin-demo`). هو مخطط ضمن ADR-023، ويُستخدم أيضًا لاختبارات CI وMaestro. إلى أن يجهز، أو إذا كانت القناة تحمل Stremio، فالبديل حساب Stremio تجريبي ليس فيه إلا add-ons لمحتوى مرخّص أو في الملكية العامة. اكتب في App Review Notes وفي Play Console خطوات الدخول ومكان الضغط للتشغيل.
5. **سياسة الخصوصية** على موقع BLOMPU تطابق الواقع: Sentry وما يُرسَل إليه بعد التنظيف، وما يُحفظ على الجهاز. يطلبها المتجران.

### وضع BLOMPU: add-on المالك تجلب ملفات المستخدم

> **بانتظار تأكيد المالك:** وصف Arab Media في هذا القسم (إضافة المالك، تعرض لكل مستخدم ملفاته من تخزينه فقط) يُعتمد رسميًا في ADR «نسخة المتاجر وسياسة المحتوى». وكذلك تسميتها «add-on BLOMPU» في الواجهة والمتجر. حتى ذلك الحين لا يُبنى عليه وصف متجر ولا ملاحظات مراجعة.

add-on التي برمجها المالك (**Arab Media**) تعرض لكل مستخدم ملفاته هو فقط، ولا توفّر كتالوجًا مشتركًا بين المستخدمين. هذا يضع BLOMPU في موقع Plezy وInfuse: مشغّل لمكتبة يملكها المستخدم. ما يلزم ليبقى كذلك أمام المراجِع:

- **المراجِع يرى مكتبة شخصية.** الحساب التجريبي يربط add-on BLOMPU بمكتبة فيها ملفات مرخّصة أو من الملكية العامة فقط، مثل Big Buck Bunny وSintel. ملاحظات المراجعة تشرح أن BLOMPU يشغّل ملفات المستخدم الخاصة من مصدره.
- **الملفات في تخزين المستخدم نفسه** (خادمه أو جهاز NAS أو تخزينه السحابي)، وهذا ما أكّده المالك. BLOMPU أداة تشغيل فقط، مثل Plex، ولا يستضيف شيئًا.
  - **قاعدة دائمة:** add-on BLOMPU لا تنسخ ملفات المستخدم إلى خوادم المشروع، ولا تخزّنها مؤقتًا هناك، ولا تتيحها لمستخدم آخر.
  - أي تغيير في ذلك يجعل المشروع مستضيف محتوى، فيحتاج قرار ADR جديدًا (يخالف ADR-017، وADR-023 الذي سيحل محله)، وشروط استخدام، وآلية لبلاغات حقوق النشر (DMCA).
- **add-ons أخرى يثبّتها المستخدم بنفسه** في حساب Stremio تظهر في التطبيق. نسخة المتجر لا تقترحها ولا تروّج لها. إن اعترض المراجِع، فالخيار الاحتياطي أن تعرض نسخة المتجر add-on BLOMPU وحدها افتراضيًا.
- **نصوص الواجهة تقول «مكتبتك»** لا «مجموعات Arab Media» ولا «كتالوج»، حتى لا يفهمها المراجِع كتالوجَ محتوى مشتركًا.
- **وصف المتجر ولقطاته** تقول «شغّل مكتبتك الشخصية»، ولا تعرض أفلامًا أو مسلسلات محمية.

> هذه القواعد قرار منتج، وليست تفصيلًا تقنيًا. تحتاج **ADR بعنوان «نسخة المتاجر وسياسة المحتوى»** يوافق عليه المالك قبل أول رفع إلى أي متجر.

---

## 2. كود واحد ونسخة لكل قناة

لا يبني Plezy نسخة منفصلة لكل متجر. يمرّر أعلامًا وقت البناء تفعّل الميزة أو تحذفها من الكود المجمَّع:

| العلَم | GitHub (تثبيت مباشر) | App Store وGoogle Play | Amazon وMicrosoft Store |
|---|---|---|---|
| فاحص التحديثات الذاتي | مفعّل | **محذوف** | محذوف |
| روابط تبرّع خارجية | مفعّلة | **محذوفة** | محذوفة |
| ميزات الداعمين | مخفية | شراء داخل التطبيق (IAP) | مجانية |
| `SENTRY_DIST` | `github-*` | `app-store` / `play-store` | `amazon` / `msstore` |

**قواعد BLOMPU المستفادة:**

- **نسخة المتجر لا تحدّث نفسها أبدًا.** Google Play يمنع التحديث من خارج المتجر (سياسة Device and Network Abuse)، وApple يرفض تنزيل كود تنفيذي. `electron-updater` أو أي فاحص تحديثات يعمل فقط في نسخ GitHub.
- **لا روابط دفع أو تبرّع خارجية في نسخ Apple وGoogle** (Apple 3.1.1). BLOMPU لا يبيع شيئًا (ADR-013)، فالأبسط ألّا يحتوي أي رابط دفع.
- **القناة تحدَّد وقت البناء، لا وقت التشغيل:** متغير `BLOMPU_CHANNEL=github|play|appstore|msstore|amazon`. الكود المغلق بعلَم القناة يُحذف من نسخة المتجر ولا يُخفى فقط.
- **أرقام بناء منفصلة لكل قناة.** يضيف Plezy مثلًا 3000 إلى `versionCode` في نسخة Amazon حتى لا يتصادم رقمها مع Google Play. رقم البناء الذي نُشر مرة لا يُستعاد أبدًا.

---

## 3. خطّا بناء منفصلان

| | نسخ GitHub | نسخ المتاجر |
|---|---|---|
| مكان البناء | GitHub Actions يدويًا (`workflow_dispatch`) | جهاز المالك بأمر واحد |
| الشرط | يرفض البناء إن لم يكن من `refs/heads/main` (مهمة `validate-trusted-ref`) | شجرة git نظيفة على `main` |
| التوقيع | الشهادة تُفك من Secret أثناء البناء، وتُحذف في خطوة `if: always()` | مفاتيح API في `.env` محلي خارج git |
| الإثبات | `actions/attest-build-provenance` لكل ملف منشور | — |
| النتيجة | مسودة GitHub Release | رفع إلى المتجر دون إرسال تلقائي للمراجعة |

**أداة النشر عند Plezy:** سكربت واحد (`deploy.py`) فيه مراحل متتالية:

1. `preflight`
2. `changelog`
3. `bump`
4. `play`
5. `ios`
6. `tvos`
7. `asc`
8. `msstore`
9. `publish`

يحفظ السكربت حالته في ملف. إذا فشلت مرحلة يكمل من مكانه، ويوجد خيار `--dry-run` يطبع كل إجراء خارجي دون تنفيذه.

**النسخة المقترحة لـBLOMPU:** `scripts/release/` في كل مستودع منصة، بالمراحل نفسها. نفّذ أولًا Fastlane لـAndroid وiOS، ثم وحّدها في سكربت واحد عند الإصدار الثالث أو الرابع.

**المفاتيح المطلوبة** (في `.env` المحلي، أو GitHub Secrets للبناء في CI، ولا تدخل المستودع أبدًا):

| المتجر | ما يلزم |
|---|---|
| Google Play | حساب خدمة JSON (`SUPPLY_JSON_KEY`)، و`upload-keystore.jks` مع كلماته. فعّل **Play App Signing** حتى تبقى مفتاح التوقيع النهائي عند Google |
| App Store | **مفتاح App Store Connect API** (`.p8` + `KEY_ID` + `ISSUER_ID`) بدل Apple ID، و`APPLE_TEAM_ID` |
| macOS خارج المتجر | شهادة Developer ID، و**Notarization** إلزامي، وإلا يحجب Gatekeeper التطبيق |
| Microsoft Store | تطبيق Azure AD مربوط بـPartner Center، وحزمة MSIX |

**ملاحظات التغيير:** يولّد Plezy ملاحظة لكل متجر من ملف ملاحظات واحد بالأمر `claude --print`، مع حد أحرف صارم: Google Play 500 حرف، وApp Store 4000. نتّبع الطريقة نفسها، مع نسخة عربية ونسخة إنجليزية لكل متجر.

---

## 4. ملفات المنصة التي تُرفض بسببها التطبيقات

### Android (`AndroidManifest.xml` و`build.gradle`)

- **احذف الصلاحيات التي تضيفها المكتبات ولا تحتاجها**، مثل `tools:node="remove"` على `READ_EXTERNAL_STORAGE` و`READ_MEDIA_*`. كل صلاحية حساسة تحتاج تبريرًا في Play Console.
- **Android TV:**
  - `android.software.leanback` مع `required="false"`؛
  - `android.hardware.touchscreen` مع `required="false"`؛
  - `android:banner` بمقاس 320×180؛
  - `LEANBACK_LAUNCHER` في الـintent-filter.
  
  بدون هذه يُرفض التطبيق من قسم TV.
- **الخدمة الأمامية:** `FOREGROUND_SERVICE_MEDIA_PLAYBACK` مع `foregroundServiceType="mediaPlayback"`، وتصريح Foreground Service في Play Console.
- **أحدث `targetSdk`** يطلبه Google Play، و**دعم صفحات 16 KB** لكل مكتبة أصلية (`.so`)، مثل libmpv وFFmpeg.
- **R8/ProGuard:** أعطال لا تظهر إلا في نسخة release. شحن Plezy مرة إصدارًا معطّلًا بسبب تقليص الكود، فصار يفحص قواعد التقليص في CI ويختبر نسخة مقلَّصة.
- **HTTP غير المشفّر وخوادم الشبكة المحلية:** `network_security_config.xml` **لا يقبل نطاقات عناوين (CIDR)**. `<domain>` فيه اسم حرفي، فإدخال `192.168.0.0` لا يطابق `192.168.1.5`، ولا يمكن إدراج عنوان يكتبه المستخدم وقت التشغيل ([Android](https://developer.android.com/privacy-and-security/security-config)). الطريقة المعتمدة:
  - `base-config cleartextTrafficPermitted="true"` لأن عناوين خوادم المستخدم غير معروفة مسبقًا؛
  - `domain-config cleartextTrafficPermitted="false"` لنقاط BLOMPU الثابتة (API Stremio، وplex.tv، وSentry)، بشهادات النظام فقط؛
  - **فحص داخل التطبيق** قبل كل اتصال: يُسمح بـ `http://` فقط إذا كان العنوان بعد حل الاسم خاصًا (RFC 1918، أو link-local، أو `fd00::/8`، أو `.local`)، ويُرفض لأي عنوان عام. هذه سياسة ADR-026 المخططة.
- **إذن الشبكة المحلية (Android 17):** التطبيق الذي يستهدف API 37 أو أعلى يُحجب عنه الوصول إلى الشبكة المحلية افتراضيًا. يلزم إعلان `ACCESS_LOCAL_NETWORK` وطلبه وقت التشغيل قبل أول اتصال. يشمل ذلك TCP إلى خادم في `192.168.x.x`، وبث UDP لاكتشاف Jellyfin وEmby، وأسماء `.local` ([Android](https://developer.android.com/privacy-and-security/local-network-permission)). اطلبه عند ضغط المستخدم «إضافة خادم» أو «ابحث في شبكتي»، لا عند الفتح، مع جملة تبرير عربية وإنجليزية.
- **رموز الأعطال:** ارفع ملفات mapping والرموز إلى Sentry مع كل بناء، وإلا تكون تقارير الأعطال غير مقروءة.
- **نموذج Data safety** يطابق ما يرسله Sentry فعلًا. SDK الخاص بـ Android يفعّل تتبّع الجلسات افتراضيًا، فيجب تعطيله ليطابق ADR-022 قبل ملء النموذج. واستنتاج الموقع من عنوان IP يحذفه على الخادم قاعدة Advanced Data Scrubbing في المنظمة (`usergeo`) لكل المشاريع.

### Apple (`Info.plist` والصلاحيات)

- `ITSAppUsesNonExemptEncryption = false`، إذا كان التطبيق لا يستخدم إلا تشفير النظام (HTTPS). بذلك لا يُسأل عن التصدير في كل رفع.
- **كل صلاحية لها جملة استخدام صادقة ومحددة**، مثل `NSLocalNetworkUsageDescription` وغيرها. الجملة العامة سبب رفض شائع (5.1.1).
- **ATS وخوادم الشبكة المحلية:** لا تستخدم `NSAllowsArbitraryLoads`.
  - `NSAllowsArbitraryLoadsForMedia` لا يكفي: يعطّل ATS لتحميل الوسائط عبر AVFoundation فقط، ولا يمس طلبات `URLSession` إلى API الخادم، أي تسجيل الدخول والمكتبات والتقدم ([Apple](https://developer.apple.com/documentation/bundleresources/information-property-list/nsapptransportsecurity/nsallowsarbitraryloadsformedia)).
  - الاستثناء الصحيح هو **`NSAllowsLocalNetworking = YES`**. يسمح بالأسماء غير المؤهلة، وبنطاقات `.local`، وبعناوين IPv4 وIPv6. هذه العناوين يحجبها iOS 17 وما بعده افتراضيًا ([Apple](https://developer.apple.com/documentation/bundleresources/information-property-list/nsapptransportsecurity/nsallowslocalnetworking)).
  - الخوادم العامة تبقى على HTTPS، وفحص داخل التطبيق يرفض `http://` لأي عنوان غير خاص، كما في Android.
- **خصوصية الشبكة المحلية:**
  - `NSLocalNetworkUsageDescription` إلزامي لأي اتصال بعنوان محلي، بجملة محددة مثل «للاتصال بخادم الوسائط في شبكتك المنزلية».
  - **بث UDP لاكتشاف Jellyfin وEmby (المنفذ 7359) يحتاج صلاحية `com.apple.developer.networking.multicast` المقيّدة.** تُطلب من Apple عبر Multicast Networking Entitlement Request قبل البناء، وبدونها يفشل البث على الأجهزة الحقيقية ([Apple](https://developer.apple.com/documentation/bundleresources/entitlements/com.apple.developer.networking.multicast)، و[TN3179](https://developer.apple.com/documentation/technotes/tn3179-understanding-local-network-privacy)).
  - إلى أن تُمنح الصلاحية، تبدأ النسخة بعنوان خادم يدوي، وبقائمة خوادم Plex من `plex.tv`، دون اكتشاف تلقائي.
- `PrivacyInfo.xcprivacy` للتطبيق ولكل SDK (Sentry مثلًا)، يذكر واجهات Required Reason API المستخدمة. SDK الخاص بـ Apple في Sentry يفعّل تتبّع الجلسات (`enableAutoSessionTracking`) افتراضيًا، فيجب تعطيله ليطابق ADR-022 قبل إجابات App Privacy.
- `UIBackgroundModes = audio` فقط إذا كان التشغيل في الخلفية أو PiP ميزة فعلية.
- **tvOS:**
  - نسخة لها `Info.plist` خاص بها؛
  - يعمل التطبيق كاملًا بالريموت دون لمس؛
  - Top Shelf اختياري ويحتاج App Group مشتركًا.
- **الترخيص:** FFmpeg وlibmpv بنسخة LGPL فقط، ومربوطة ديناميكيًا كـframework. أي مكتبة GPL تمنع النشر في App Store.

### Desktop

- **Microsoft Store:**
  - حزمة MSIX من البناء نفسه؛
  - قناة `msstore`؛
  - التحديث الذاتي معطّل داخل حزمة MSIX، ويُكتشف ذلك وقت التشغيل.
- **macOS خارج المتجر:**
  - توقيع Developer ID؛
  - Hardened Runtime؛
  - Notarization؛
  - تحديثات موقّعة (EdDSA في Sparkle، أو توقيع electron-updater).
- **Linux:** حِزم deb وrpm وAppImage وFlatpak من CI، ولكل منها اختبار تثبيت سريع.

---

## 5. حراسة بالكود لا بالذاكرة

يحوّل Plezy كل خطأ وقع مرة إلى فحص في CI. لكل فحص اختبار، والوكلاء يشغّلونه قبل الـPull Request. أمثلة نتبنّاها في BLOMPU تدريجيًا:

| الفحص | ما يمنعه |
|---|---|
| `check_workflow_action_pins` | Action غير مثبّت بـSHA |
| `check_workflow_security` | صلاحيات واسعة أو أسرار في سياق غير موثوق |
| `check_user_facing_errors` | نص استثناء خام أو رابط خادم يظهر للمستخدم |
| `check_hardcoded_strings` | نص واجهة غير مترجم (عندنا: عربي وإنجليزي) |
| `check_shrinker_rules` | نسخة release تتعطل بسبب R8 |
| `check_icon_consistency` | أيقونة أو بانر TV ناقص لمقاس أو منصة |
| `verify_runtime_inputs` | مكتبة أصلية (libmpv) غير مطابقة لبصمة SHA-256 في ملف القفل |

**اختبار شامل على جهاز:** يشغّل Plezy تدفقات Maestro على محاكي Android أمام خادم تجريبي معروف المحتوى. التدفقات تشمل الدخول والبحث وتشغيل كل ترميز. نحتاج مثلها لـBLOMPU: خادم Jellyfin التجريبي نفسه الذي يُعطى لمراجع المتجر (القاعدة 4 في القسم 1)، وتدفقات Maestro لـAndroid وAndroid TV. ويُضاف حساب Stremio تجريبي ثابت للقنوات التي تحمل مزوّد Stremio.

**أداة تحكّم للوكيل:** نسخ debug في Plezy تكشف واجهة `ext.plezy.agent`، ويتحكم بها الوكيل عبر CLI بأوامر مثل الحالة والإعدادات والبحث وبدء التشغيل وإيقافه. لا تُسجَّل هذه الواجهة في نسخة release أبدًا. بها يتحقق Claude من التشغيل فعليًا ولا يكتفي بنجاح البناء. فكرة مناسبة لـBLOMPU-Desktop عبر IPC في وضع التطوير فقط.

---

## 6. حماية الاسم

يفصل Plezy في `TRADEMARKS.md` بين رخصة الكود وحقوق الاسم والشعار. أي fork يُنشر في متجر يجب أن يغيّر:

- الاسم والأيقونة؛
- معرّف الحزمة؛
- مخطط الروابط (`plezy://`)؛
- خوادم المشروع.

يستند Plezy في ذلك إلى إرشاد Apple **4.1(c)**. أضف `TRADEMARKS.md` مماثلًا إلى مستودع `BLOMPU` قبل أول نشر، وسجّل معرّفات الحزم مبكرًا (`app.blompu.*` مثلًا). **معرّف الحزمة لا يتغير بعد النشر.**

---

## قائمة ما قبل أول رفع

انسخها في بلاغ بقالب «مهمة تنفيذ» لكل منصة:

- [ ] ADR «نسخة المتاجر وسياسة المحتوى» موافَق عليه
- [ ] معرّف الحزمة نهائي ومسجّل في المتجر
- [ ] علَم `BLOMPU_CHANNEL` يحذف التحديث الذاتي وروابط الدفع من نسخة المتجر
- [ ] لا صلاحيات زائدة، ولكل صلاحية جملة استخدام عربية وإنجليزية
- [ ] `PrivacyInfo.xcprivacy` (Apple) ونموذج Data safety (Google) يطابقان الواقع
- [ ] سياسة خصوصية منشورة برابط ثابت
- [ ] خادم Jellyfin تجريبي للمراجِع (أو حساب Stremio فيه add-ons لمحتوى مرخّص فقط)، وملاحظات مراجعة مكتوبة
- [ ] الشبكة المحلية: `NSLocalNetworkUsageDescription` و`NSAllowsLocalNetworking`، وصلاحية multicast إن وُجد اكتشاف (Apple)؛ و`ACCESS_LOCAL_NETWORK` مع طلبه وقت التشغيل، و`base-config` مع الفحص داخل التطبيق (Android)
- [ ] تتبّع جلسات Sentry معطّل في SDK كل منصة (ADR-022)
- [ ] نسخة release (مقلّصة وموقّعة) مجرّبة على جهاز حقيقي، وTV إن وُجد
- [ ] رموز الأعطال مرفوعة إلى Sentry
- [ ] لقطات المتجر بلا اسم Stremio أو شعاره، ولا عناوين أفلام محمية
- [ ] مفاتيح التوقيع وAPI في `.env` محلي وGitHub Secrets فقط، مع نسخة احتياطية خارج الجهاز
