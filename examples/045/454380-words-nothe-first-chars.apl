# مثال 454380 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454380-words-nothe-first-chars.apl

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
    لو w != "the":
      r.أضف(w[0])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer yellow brown"), 3, "حالة 2")
تأكد_يساوي(ف("window pencil dog dog brown noon"), 6, "حالة 3")
تأكد_يساوي(ف("orange cloud planet summer light river level moon"), 8, "حالة 4")
تأكد_يساوي(ف("over planet yellow fox the summer loop star"), 7, "حالة 5")
