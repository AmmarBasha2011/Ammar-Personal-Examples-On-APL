# مثال 717414 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717414-words-nothe-first-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange"), ["o"], "حالة 2")
تأكد_يساوي(ف("banana orange code planet dog"), ["b", "c", "d", "o", "p"], "حالة 3")
تأكد_يساوي(ف("level purple light apple fox river light dog"), ["a", "d", "f", "l", "l", "l", "p", "r"], "حالة 4")
تأكد_يساوي(ف("pencil yellow list noon window banana"), ["b", "l", "n", "p", "w", "y"], "حالة 5")
