# مثال 191397 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191397-words-nothe-first-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow"), ["y"], "حالة 2")
تأكد_يساوي(ف("winter banana forest eye code yellow"), ["y", "w", "f", "e", "c", "b"], "حالة 3")
تأكد_يساوي(ف("planet ocean silver over yellow summer"), ["y", "s", "s", "p", "o", "o"], "حالة 4")
تأكد_يساوي(ف("tree planet ocean purple light dog tree"), ["t", "t", "p", "p", "o", "l", "d"], "حالة 5")
