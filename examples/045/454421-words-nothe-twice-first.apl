# مثال 454421 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454421-words-nothe-twice-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "moonmoon", "حالة 2")
تأكد_يساوي(ف("winter garden star quick rocket"), "winterwinter", "حالة 3")
تأكد_يساوي(ف("fox item banana yellow dog dog bridge"), "foxfox", "حالة 4")
تأكد_يساوي(ف("winter pencil loop purple light the jumps noon silver"), "winterwinter", "حالة 5")
