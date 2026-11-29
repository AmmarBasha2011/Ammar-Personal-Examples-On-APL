# مثال 191446 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191446-words-nothe-tail-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden winter"), ["inter", "arden"], "حالة 2")
تأكد_يساوي(ف("fox silver tent eye"), ["ye", "ent", "ilver", "ox"], "حالة 3")
تأكد_يساوي(ف("silver data silver jumps tent noon code ocean"), ["cean", "ode", "oon", "ent", "umps", "ilver", "ata", "ilver"], "حالة 4")
تأكد_يساوي(ف("fox level loop night orange winter tent"), ["ent", "inter", "range", "ight", "oop", "evel", "ox"], "حالة 5")
