# مثال 980995 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter late, map two, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980995-words-late-two-chars.apl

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
      r.أضف(w[:2])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("level light"), 0, "حالة 2")
تأكد_يساوي(ف("item level list light"), 0, "حالة 3")
تأكد_يساوي(ف("silver lazy tent planet bridge tree over item"), 10, "حالة 4")
تأكد_يساوي(ف("market night noon purple level apple window brown market"), 12, "حالة 5")
