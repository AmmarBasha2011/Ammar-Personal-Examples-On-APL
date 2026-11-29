# مثال 454399 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454399-words-nothe-two-join.apl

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
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code"), "co", "حالة 2")
تأكد_يساوي(ف("over summer purple garden"), "ov su pu ga", "حالة 3")
تأكد_يساوي(ف("jumps noon silver brown tree bridge code market"), "ju no si br tr br co ma", "حالة 4")
تأكد_يساوي(ف("item purple code banana tree noon loop moon"), "it pu co ba tr no lo mo", "حالة 5")
