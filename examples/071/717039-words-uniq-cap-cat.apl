# مثال 717039 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717039-words-uniq-cap-cat.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket"), "Rocket", "حالة 2")
تأكد_يساوي(ف("market winter noon rocket data"), "MarketWinterRocket", "حالة 3")
تأكد_يساوي(ف("river cloud banana winter orange garden"), "CloudWinterOrangeGarden", "حالة 4")
تأكد_يساوي(ف("over fox brown market radar loop rocket tent"), "OverFoxBrownMarketRocket", "حالة 5")
