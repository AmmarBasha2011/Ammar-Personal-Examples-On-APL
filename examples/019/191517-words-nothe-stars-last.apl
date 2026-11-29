# مثال 191517 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191517-words-nothe-stars-last.apl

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
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market winter apple"), "*apple*", "حالة 2")
تأكد_يساوي(ف("data cloud apple river"), "*river*", "حالة 3")
تأكد_يساوي(ف("level ocean window tree loop night over pencil"), "*pencil*", "حالة 4")
تأكد_يساوي(ف("brown eye dog brown tent noon level level"), "*level*", "حالة 5")
