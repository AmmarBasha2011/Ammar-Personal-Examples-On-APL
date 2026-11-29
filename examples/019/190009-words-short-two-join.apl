# مثال 190009 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190009-words-short-two-join.apl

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
    لو طول(w) < 5:
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market code window"), "co", "حالة 2")
تأكد_يساوي(ف("night apple radar moon planet"), "mo", "حالة 3")
تأكد_يساوي(ف("list level item radar code fox window"), "li it co fo", "حالة 4")
تأكد_يساوي(ف("list river tent kayak level kayak summer rocket"), "li te", "حالة 5")
