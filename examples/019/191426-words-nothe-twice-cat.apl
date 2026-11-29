# مثال 191426 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191426-words-nothe-twice-cat.apl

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
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange data bridge"), "orangeorangedatadatabridgebridge", "حالة 2")
تأكد_يساوي(ف("cloud summer loop lazy stone the"), "cloudcloudsummersummerlooplooplazylazystonestone", "حالة 3")
تأكد_يساوي(ف("star tent garden ocean radar fox orange silver"), "starstartenttentgardengardenoceanoceanradarradarfoxfoxorangeorangesilversilver", "حالة 4")
تأكد_يساوي(ف("tree forest light ocean ocean over"), "treetreeforestforestlightlightoceanoceanoceanoceanoverover", "حالة 5")
