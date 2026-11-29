# مثال 191450 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191450-words-nothe-tail-desc.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w != "the":
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak apple purple"), ["urple", "pple", "ayak"], "حالة 2")
تأكد_يساوي(ف("apple purple data pencil"), ["urple", "pple", "encil", "ata"], "حالة 3")
تأكد_يساوي(ف("winter list yellow over loop"), ["ver", "oop", "ist", "inter", "ellow"], "حالة 4")
تأكد_يساوي(ف("cloud dog lazy item tent tree"), ["tem", "ree", "og", "loud", "ent", "azy"], "حالة 5")
