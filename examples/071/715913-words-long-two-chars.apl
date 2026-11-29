# مثال 715913 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق أول حرفين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter long, map two, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715913-words-long-two-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter code lazy"), 2, "حالة 2")
تأكد_يساوي(ف("cloud light fox brown stone quick"), 0, "حالة 3")
تأكد_يساوي(ف("rocket radar banana lazy cloud tent star cloud"), 4, "حالة 4")
تأكد_يساوي(ف("light river silver list river fox winter code"), 4, "حالة 5")
