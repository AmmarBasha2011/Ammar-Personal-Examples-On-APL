# مثال 979141 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرفين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter long, map two, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979141-words-long-two-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data code tent"), 6, "حالة 2")
تأكد_يساوي(ف("window item moon star"), 8, "حالة 3")
تأكد_يساوي(ف("radar garden planet summer apple brown data ocean"), 16, "حالة 4")
تأكد_يساوي(ف("pencil brown list winter loop river cloud light tent"), 18, "حالة 5")
