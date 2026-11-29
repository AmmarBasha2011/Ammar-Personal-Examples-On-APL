# مثال 980990 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter late, map two, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980990-words-late-two-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter"), "wi", "حالة 2")
تأكد_يساوي(ف("kayak rocket river orange garden pencil"), "roriorpe", "حالة 3")
تأكد_يساوي(ف("data light light market pencil"), "mape", "حالة 4")
تأكد_يساوي(ف("tent lazy quick lazy loop garden kayak over"), "tequov", "حالة 5")
