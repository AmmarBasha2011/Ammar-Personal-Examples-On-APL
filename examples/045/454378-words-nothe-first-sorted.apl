# مثال 454378 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454378-words-nothe-first-sorted.apl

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
تأكد_يساوي(ف("fox banana winter"), ["b", "f", "w"], "حالة 2")
تأكد_يساوي(ف("winter bridge brown yellow"), ["b", "b", "w", "y"], "حالة 3")
تأكد_يساوي(ف("noon pencil cloud winter code the tree bridge"), ["b", "c", "c", "n", "p", "t", "w"], "حالة 4")
تأكد_يساوي(ف("ocean noon yellow silver market apple silver purple data"), ["a", "d", "m", "n", "o", "p", "s", "s", "y"], "حالة 5")
