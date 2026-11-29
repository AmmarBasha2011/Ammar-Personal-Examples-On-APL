# مثال 715906 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715906-words-long-two-join.apl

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
    لو طول(w) > 3:
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list purple"), "li pu", "حالة 2")
تأكد_يساوي(ف("river summer dog item loop banana"), "ri su it lo ba", "حالة 3")
تأكد_يساوي(ف("lazy river rocket apple jumps market"), "la ri ro ap ju ma", "حالة 4")
تأكد_يساوي(ف("kayak data yellow planet ocean rocket night"), "ka da ye pl oc ro ni", "حالة 5")
