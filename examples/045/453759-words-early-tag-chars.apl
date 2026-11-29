# مثال 453759 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter early, map tag, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453759-words-early-tag-chars.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud garden river"), 4, "حالة 2")
تأكد_يساوي(ف("level over the brown garden"), 6, "حالة 3")
تأكد_يساوي(ف("planet radar star window star silver"), 0, "حالة 4")
تأكد_يساوي(ف("planet jumps light star jumps apple silver window"), 8, "حالة 5")
