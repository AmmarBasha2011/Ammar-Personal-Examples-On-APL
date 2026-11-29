# مثال 715903 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق آخر حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter long, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715903-words-long-last-chars.apl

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
      r.أضف(w[-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("eye star"), 0, "حالة 2")
تأكد_يساوي(ف("winter forest summer radar light silver"), 4, "حالة 3")
تأكد_يساوي(ف("market data item radar radar planet level silver"), 3, "حالة 4")
تأكد_يساوي(ف("noon moon banana level light moon river"), 1, "حالة 5")
