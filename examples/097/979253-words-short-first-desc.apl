# مثال 979253 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979253-words-short-first-desc.apl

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
    لو طول(w) < 4:
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the night item"), ["t"], "حالة 2")
تأكد_يساوي(ف("pencil fox orange over"), ["f"], "حالة 3")
تأكد_يساوي(ف("winter winter code rocket item pencil moon"), [], "حالة 4")
تأكد_يساوي(ف("level night light cloud orange ocean code item"), [], "حالة 5")
