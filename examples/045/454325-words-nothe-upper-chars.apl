# مثال 454325 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454325-words-nothe-upper-chars.apl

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
      r.أضف(w.علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden bridge tree"), 16, "حالة 2")
تأكد_يساوي(ف("apple tent loop silver"), 19, "حالة 3")
تأكد_يساوي(ف("garden garden level forest cloud banana cloud"), 39, "حالة 4")
تأكد_يساوي(ف("noon garden orange night noon stone stone"), 35, "حالة 5")
