# مثال 453679 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter early, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453679-words-early-first-chars.apl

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
    لو w[0] < "m":
      r.أضف(w[0])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the kayak stone"), 1, "حالة 2")
تأكد_يساوي(ف("ocean level brown star item"), 3, "حالة 3")
تأكد_يساوي(ف("banana code forest yellow quick pencil"), 3, "حالة 4")
تأكد_يساوي(ف("night fox bridge lazy summer eye garden list"), 6, "حالة 5")
