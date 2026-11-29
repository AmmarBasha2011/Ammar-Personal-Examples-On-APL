# مثال 189893 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189893-words-long-two-desc.apl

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
    لو طول(w) > 5:
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), [], "حالة 2")
تأكد_يساوي(ف("forest loop apple list noon river"), ["fo"], "حالة 3")
تأكد_يساوي(ف("kayak cloud banana the jumps fox"), ["ba"], "حالة 4")
تأكد_يساوي(ف("market market radar star item orange winter cloud pencil"), ["wi", "pe", "or", "ma", "ma"], "حالة 5")
