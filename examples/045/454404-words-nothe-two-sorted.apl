# مثال 454404 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454404-words-nothe-two-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana tree"), ["ba", "tr"], "حالة 2")
تأكد_يساوي(ف("code over light light"), ["co", "li", "li", "ov"], "حالة 3")
تأكد_يساوي(ف("level market night item bridge"), ["br", "it", "le", "ma", "ni"], "حالة 4")
تأكد_يساوي(ف("data over pencil jumps brown planet night jumps"), ["br", "da", "ju", "ju", "ni", "ov", "pe", "pl"], "حالة 5")
