# مثال 190787 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter early, map tag, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190787-words-early-tag-chars.apl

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
تأكد_يساوي(ف("radar data"), 2, "حالة 2")
تأكد_يساوي(ف("night light yellow data yellow apple"), 6, "حالة 3")
تأكد_يساوي(ف("market planet window level eye data loop"), 8, "حالة 4")
تأكد_يساوي(ف("market garden fox level loop list kayak loop purple"), 14, "حالة 5")
