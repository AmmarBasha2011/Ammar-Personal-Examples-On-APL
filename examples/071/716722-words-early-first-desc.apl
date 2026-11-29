# مثال 716722 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716722-words-early-first-desc.apl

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
    لو w[0] < "m":
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden loop"), ["l", "g"], "حالة 2")
تأكد_يساوي(ف("fox radar code radar"), ["f", "c"], "حالة 3")
تأكد_يساوي(ف("data item light summer dog moon item lazy"), ["l", "l", "i", "i", "d", "d"], "حالة 4")
تأكد_يساوي(ف("loop radar moon light fox winter garden night fox"), ["l", "l", "g", "f", "f"], "حالة 5")
