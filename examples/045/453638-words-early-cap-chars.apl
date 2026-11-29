# مثال 453638 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter early, map cap, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453638-words-early-cap-chars.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("planet banana star"), 6, "حالة 2")
تأكد_يساوي(ف("dog garden apple forest"), 20, "حالة 3")
تأكد_يساوي(ف("brown stone level code lazy quick orange bridge"), 24, "حالة 4")
تأكد_يساوي(ف("light silver stone orange summer over tent the"), 5, "حالة 5")
