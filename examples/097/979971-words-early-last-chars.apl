# مثال 979971 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter early, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979971-words-early-last-chars.apl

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
      r.أضف(w[-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("rocket silver yellow"), 0, "حالة 2")
تأكد_يساوي(ف("cloud quick lazy light market"), 3, "حالة 3")
تأكد_يساوي(ف("jumps garden item bridge silver cloud"), 5, "حالة 4")
تأكد_يساوي(ف("planet code stone banana pencil fox quick purple forest"), 4, "حالة 5")
