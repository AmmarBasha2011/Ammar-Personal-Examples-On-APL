# مثال 454212 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter exact, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454212-words-exact-first-chars.apl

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
    لو طول(w) == 6:
      r.أضف(w[0])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("silver apple radar"), 1, "حالة 2")
تأكد_يساوي(ف("night loop banana yellow summer apple"), 3, "حالة 3")
تأكد_يساوي(ف("eye quick stone radar tent"), 0, "حالة 4")
تأكد_يساوي(ف("brown kayak apple brown night pencil yellow data bridge"), 3, "حالة 5")
