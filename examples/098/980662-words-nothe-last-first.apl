# مثال 980662 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980662-words-nothe-last-first.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item stone radar"), "m", "حالة 2")
تأكد_يساوي(ف("jumps lazy loop rocket window"), "s", "حالة 3")
تأكد_يساوي(ف("winter lazy data dog river"), "r", "حالة 4")
تأكد_يساوي(ف("winter the lazy cloud code summer garden kayak star"), "r", "حالة 5")
