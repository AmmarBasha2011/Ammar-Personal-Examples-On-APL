# مثال 717700 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter late, map cap, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717700-words-late-cap-chars.apl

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
    لو w[0] >= "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("night orange yellow"), 17, "حالة 2")
تأكد_يساوي(ف("night summer summer the over cloud"), 24, "حالة 3")
تأكد_يساوي(ف("rocket lazy brown rocket data silver"), 18, "حالة 4")
تأكد_يساوي(ف("market data radar eye ocean pencil pencil kayak fox"), 28, "حالة 5")
