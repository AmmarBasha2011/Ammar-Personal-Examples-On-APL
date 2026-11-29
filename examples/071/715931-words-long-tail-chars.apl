# مثال 715931 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة بدون أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter long, map tail, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715931-words-long-tail-chars.apl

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
      r.أضف(w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("star light"), 0, "حالة 2")
تأكد_يساوي(ف("night purple data radar stone yellow"), 10, "حالة 3")
تأكد_يساوي(ف("moon summer purple bridge pencil dog cloud cloud"), 20, "حالة 4")
تأكد_يساوي(ف("winter bridge forest purple fox light light planet"), 25, "حالة 5")
