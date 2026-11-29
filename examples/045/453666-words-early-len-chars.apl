# مثال 453666 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق طول الكلمة كنص، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter early, map len, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453666-words-early-len-chars.apl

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
      r.أضف(str(طول(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("banana level yellow"), 2, "حالة 2")
تأكد_يساوي(ف("bridge dog eye dog data bridge"), 6, "حالة 3")
تأكد_يساوي(ف("level jumps market level lazy dog eye"), 6, "حالة 4")
تأكد_يساوي(ف("light stone market window dog window orange data"), 3, "حالة 5")
