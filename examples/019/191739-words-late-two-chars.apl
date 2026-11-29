# مثال 191739 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter late, map two, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191739-words-late-two-chars.apl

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
تأكد_يساوي(ف("market"), 2, "حالة 2")
تأكد_يساوي(ف("moon planet the yellow"), 8, "حالة 3")
تأكد_يساوي(ف("yellow ocean banana eye market brown fox window"), 8, "حالة 4")
تأكد_يساوي(ف("item pencil noon river pencil planet garden planet stone"), 14, "حالة 5")
