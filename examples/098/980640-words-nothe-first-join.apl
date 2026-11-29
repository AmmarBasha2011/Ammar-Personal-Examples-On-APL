# مثال 980640 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980640-words-nothe-first-join.apl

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
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps loop data"), "j l d", "حالة 2")
تأكد_يساوي(ف("market level data apple light list"), "m l d a l l", "حالة 3")
تأكد_يساوي(ف("tree light light item purple stone"), "t l l i p s", "حالة 4")
تأكد_يساوي(ف("silver pencil jumps brown brown apple code summer dog"), "s p j b b a c s d", "حالة 5")
