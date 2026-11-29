# مثال 979146 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979146-words-long-two-desc.apl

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
تأكد_يساوي(ف("the forest"), ["fo"], "حالة 2")
تأكد_يساوي(ف("winter loop planet night tent garden"), ["wi", "pl", "ga"], "حالة 3")
تأكد_يساوي(ف("forest kayak orange yellow banana item"), ["ye", "or", "fo", "ba"], "حالة 4")
تأكد_يساوي(ف("data orange silver pencil apple summer tree banana"), ["su", "si", "pe", "or", "ba"], "حالة 5")
