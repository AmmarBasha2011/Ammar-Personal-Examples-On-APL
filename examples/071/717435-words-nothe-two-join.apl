# مثال 717435 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717435-words-nothe-two-join.apl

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
تأكد_يساوي(ف("stone fox"), "st fo", "حالة 2")
تأكد_يساوي(ف("list kayak night the light"), "li ka ni li", "حالة 3")
تأكد_يساوي(ف("code stone rocket yellow purple loop"), "co st ro ye pu lo", "حالة 4")
تأكد_يساوي(ف("dog forest eye planet planet window stone"), "do fo ey pl pl wi st", "حالة 5")
