# مثال 454042 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454042-words-uniq-first-sorted.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent"), [], "حالة 2")
تأكد_يساوي(ف("radar winter stone tree eye river"), ["s", "w"], "حالة 3")
تأكد_يساوي(ف("noon night banana purple quick list window tree"), ["l", "n", "q"], "حالة 4")
تأكد_يساوي(ف("purple star night level planet dog stone yellow lazy"), ["d", "l", "n", "p", "s", "s"], "حالة 5")
