# مثال 191445 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191445-words-nothe-tail-chars.apl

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
      r.أضف(w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("yellow level pencil"), 14, "حالة 2")
تأكد_يساوي(ف("orange winter forest yellow tent banana"), 28, "حالة 3")
تأكد_يساوي(ف("light silver bridge level eye"), 20, "حالة 4")
تأكد_يساوي(ف("night forest level lazy ocean cloud radar"), 28, "حالة 5")
